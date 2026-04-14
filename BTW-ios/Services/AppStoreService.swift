//
//  AppStoreService.swift
//  BTW-ios
//

import UIKit

struct AppStoreData {
    let icon: UIImage?
    let description: String?
}

class AppStoreService {

    static let shared = AppStoreService()

    private var iconCache: [String: UIImage] = [:]
    private var descriptionCache: [String: String] = [:]

    // MARK: - Public

    /// Fetches the app icon and description for a given App Store URL.
    /// Calls completion on the main thread.
    func fetchAppData(for appStoreURL: String, completion: @escaping (AppStoreData) -> Void) {
        let cachedIcon = iconCache[appStoreURL]
        let cachedDescription = descriptionCache[appStoreURL]
        
        // If both are cached, return immediately
        if cachedIcon != nil && cachedDescription != nil {
            completion(AppStoreData(icon: cachedIcon, description: cachedDescription))
            return
        }

        guard let appID = extractAppID(from: appStoreURL) else {
            completion(AppStoreData(icon: nil, description: nil))
            return
        }

        fetchAppInfo(appID: appID) { [weak self] artworkURL, description in
            // Cache the description if found
            if let description {
                self?.descriptionCache[appStoreURL] = description
            }
            
            // If we already have a cached icon, return it with the new description
            if let cachedIcon = self?.iconCache[appStoreURL] {
                DispatchQueue.main.async {
                    completion(AppStoreData(icon: cachedIcon, description: description))
                }
                return
            }
            
            // Download the icon if we have an artwork URL
            guard let artworkURL else {
                DispatchQueue.main.async {
                    completion(AppStoreData(icon: nil, description: description))
                }
                return
            }
            
            self?.downloadImage(from: artworkURL) { image in
                if let image {
                    self?.iconCache[appStoreURL] = image
                }
                completion(AppStoreData(icon: image, description: description))
            }
        }
    }
    
    /// Legacy method for backwards compatibility
    /// Fetches the app icon for a given App Store URL.
    /// Calls completion on the main thread.
    func fetchIcon(for appStoreURL: String, completion: @escaping (UIImage?) -> Void) {
        fetchAppData(for: appStoreURL) { data in
            completion(data.icon)
        }
    }

    // MARK: - Private

    /// Extracts the numeric app ID from a URL like:
    /// https://apps.apple.com/us/app/some-app/id1362260035  →  "1362260035"
    private func extractAppID(from urlString: String) -> String? {
        guard let url = URL(string: urlString),
              let lastComponent = url.pathComponents.last,
              lastComponent.hasPrefix("id") else { return nil }
        return String(lastComponent.dropFirst(2))
    }

    /// Calls the iTunes Lookup API to get the artworkUrl512 and description for the given app ID.
    private func fetchAppInfo(appID: String, completion: @escaping (URL?, String?) -> Void) {
        guard let lookupURL = URL(string: "https://itunes.apple.com/lookup?id=\(appID)") else {
            DispatchQueue.main.async { completion(nil, nil) }
            return
        }

        URLSession.shared.dataTask(with: lookupURL) { data, _, _ in
            guard
                let data,
                let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                let results = json["results"] as? [[String: Any]],
                let first = results.first
            else {
                DispatchQueue.main.async { completion(nil, nil) }
                return
            }
            
            let artworkURL: URL? = {
                guard let artworkString = first["artworkUrl512"] as? String else { return nil }
                return URL(string: artworkString)
            }()
            
            let description = first["description"] as? String
            
            DispatchQueue.main.async { completion(artworkURL, description) }
        }.resume()
    }

    /// Downloads and decodes an image from a URL.
    private func downloadImage(from url: URL, completion: @escaping (UIImage?) -> Void) {
        URLSession.shared.dataTask(with: url) { data, _, _ in
            let image = data.flatMap { UIImage(data: $0) }
            DispatchQueue.main.async { completion(image) }
        }.resume()
    }
}
