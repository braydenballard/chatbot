import SwiftUI

struct VillageBackground: View {
    private let treeSeeds: [CGPoint] = [
        CGPoint(x: 0.06, y: 0.14), CGPoint(x: 0.12, y: 0.24), CGPoint(x: 0.90, y: 0.12),
        CGPoint(x: 0.96, y: 0.22), CGPoint(x: 0.04, y: 0.58), CGPoint(x: 0.08, y: 0.80),
        CGPoint(x: 0.94, y: 0.58), CGPoint(x: 0.92, y: 0.82), CGPoint(x: 0.50, y: 0.10),
        CGPoint(x: 0.28, y: 0.06), CGPoint(x: 0.72, y: 0.06), CGPoint(x: 0.14, y: 0.94),
        CGPoint(x: 0.86, y: 0.94), CGPoint(x: 0.45, y: 0.96)
    ]

    var body: some View {
        Canvas { context, size in
            let grass = Path(CGRect(origin: .zero, size: size))
            context.fill(grass, with: .color(Color(red: 0.33, green: 0.52, blue: 0.29)))

            var paths = Path()
            paths.addRect(CGRect(x: size.width * 0.46, y: 0, width: size.width * 0.08, height: size.height))
            paths.addRect(CGRect(x: 0, y: size.height * 0.46, width: size.width, height: size.height * 0.08))
            context.fill(paths, with: .color(Color(red: 0.60, green: 0.47, blue: 0.31)))

            for seed in treeSeeds {
                let center = CGPoint(x: seed.x * size.width, y: seed.y * size.height)
                let trunk = Path(CGRect(x: center.x - 2, y: center.y, width: 4, height: 10))
                context.fill(trunk, with: .color(Color(red: 0.40, green: 0.28, blue: 0.16)))
                let leaves = Path(ellipseIn: CGRect(x: center.x - 11, y: center.y - 18, width: 22, height: 22))
                context.fill(leaves, with: .color(Color(red: 0.16, green: 0.40, blue: 0.19)))
            }
        }
        .ignoresSafeArea()
    }
}
