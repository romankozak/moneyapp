import ProjectDescription

let project = Project(
    name: "MoneyApp",
    organizationName: "me.romankozak",
    targets: [
        .target(
            name: "App",
            destinations: .iOS,
            product: .app,
            bundleId: "me.romankozak.moneyapp",
            infoPlist: .extendingDefault(with: [
                "CFBundleDisplayName": "MoneyApp"
            ]),
            sources: ["Targets/App/Sources/**"],
            resources: ["Targets/App/Resources/**"],
            dependencies: [
                .target(name: "Presentation"),
                .target(name: "Domain")
            ]
        ),
        .target(
            name: "AppTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "me.romankozak.moneyapp.tests",
            infoPlist: .default,
            sources: ["Targets/App/Tests/**"],
            dependencies: [
                .target(name: "App")
            ]
        ),
        .target(
            name: "Presentation",
            destinations: .iOS,
            product: .framework,
            bundleId: "me.romankozak.moneyapp.presentation",
            infoPlist: .default,
            sources: ["Targets/Presentation/Sources/**"],
            resources: [],
            dependencies: [
                .target(name: "Domain")
            ]
        ),
        .target(
            name: "PresentationTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "me.romankozak.moneyapp.presentation.tests",
            infoPlist: .default,
            sources: ["Targets/Presentation/Tests/**"],
            dependencies: [
                .target(name: "Presentation")
            ]
        ),
        .target(
            name: "Domain",
            destinations: .iOS,
            product: .framework,
            bundleId: "me.romankozak.moneyapp.domain",
            infoPlist: .default,
            sources: ["Targets/Domain/Sources/**"],
            dependencies: []
        ),
        .target(
            name: "DomainTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "me.romankozak.moneyapp.domain.tests",
            infoPlist: .default,
            sources: ["Targets/Domain/Tests/**"],
            dependencies: [
                .target(name: "Domain")
            ]
        )
    ]
)
