// swift-tools-version:5.7
 import PackageDescription

 let package = Package(
     name: "AIChatbotApp",
     platforms: [
         .iOS(.v15)
     ],
     products: [
         .executable(
             name: "AIChatbotApp",
             targets: ["AIChatbotApp"]
         )
     ],
     dependencies: [
         .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.6.2")
     ],
     targets: [
         .executableTarget(
             name: "AIChatbotApp",
             dependencies: ["Alamofire"],
             path: "Sources/AIChatbotApp"
         )
     ]
 )
