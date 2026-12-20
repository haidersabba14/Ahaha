import ProjectDescription

let project = Project(
    name: "HAIDERWatch",
    targets: [
        .target(
            name: "HAIDERWatch",
            destinations: [.appleWatch],
            product: .app,
            bundleId: "com.haider.watch.ultimate",
            deploymentTargets: .watchOS("8.0"),
            infoPlist: .extendingDefault(with: [
                "CFBundleDisplayName": "HAIDER WATCH",
                "WKApplication": true,
                "WKCompanionAppBundleIdentifier": "com.haider.watch.companion",
                "NSHealthShareUsageDescription": "Health access is not requested by this app."
            ]),
            sources: ["Sources/**"],
            settings: .settings(
                base: [
                    "SWIFT_VERSION": "5.0",
                    "TARGETED_DEVICE_FAMILY": "4",
                    "GENERATE_INFOPLIST_FILE": "YES",
                    "CODE_SIGN_STYLE": "Automatic"
                ]
            )
        )
    ]
)
