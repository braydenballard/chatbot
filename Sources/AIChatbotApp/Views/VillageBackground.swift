import SwiftUI

struct VillageBackground: View {
    let agents: [Agent]

    private let treeSeeds: [CGPoint] = [
        CGPoint(x: 0.06, y: 0.14), CGPoint(x: 0.12, y: 0.24), CGPoint(x: 0.90, y: 0.12),
        CGPoint(x: 0.96, y: 0.22), CGPoint(x: 0.04, y: 0.58), CGPoint(x: 0.08, y: 0.80),
        CGPoint(x: 0.94, y: 0.58), CGPoint(x: 0.92, y: 0.82), CGPoint(x: 0.50, y: 0.10),
        CGPoint(x: 0.28, y: 0.06), CGPoint(x: 0.72, y: 0.06), CGPoint(x: 0.14, y: 0.94),
        CGPoint(x: 0.86, y: 0.94), CGPoint(x: 0.45, y: 0.96)
    ]

    private let wellPosition = CGPoint(x: 0.50, y: 0.60)
    private let watchtowerPosition = CGPoint(x: 0.90, y: 0.44)
    private let townHallPosition = CGPoint(x: 0.50, y: 0.46)

    var body: some View {
        Canvas { context, size in
            drawGround(in: context, size: size)
            drawPaths(in: context, size: size)

            for seed in treeSeeds {
                drawTree(in: context, size: size, at: seed)
            }

            drawWell(in: context, size: size, at: wellPosition)
            drawWatchtower(in: context, size: size, at: watchtowerPosition)
            drawTownHall(in: context, size: size, at: townHallPosition)

            for agent in agents {
                drawHut(in: context, size: size, at: agent.homePosition, color: agent.accentColor)
            }
        }
        .ignoresSafeArea()
    }

    private func drawGround(in context: GraphicsContext, size: CGSize) {
        let grass = Path(CGRect(origin: .zero, size: size))
        context.fill(grass, with: .color(Color(red: 0.33, green: 0.52, blue: 0.29)))
    }

    private func drawPaths(in context: GraphicsContext, size: CGSize) {
        var paths = Path()
        paths.addRect(CGRect(x: size.width * 0.46, y: 0, width: size.width * 0.08, height: size.height))
        paths.addRect(CGRect(x: 0, y: size.height * 0.46, width: size.width, height: size.height * 0.08))
        context.fill(paths, with: .color(Color(red: 0.60, green: 0.47, blue: 0.31)))
    }

    private func drawTree(in context: GraphicsContext, size: CGSize, at seed: CGPoint) {
        let center = CGPoint(x: seed.x * size.width, y: seed.y * size.height)
        let trunk = Path(CGRect(x: center.x - 2, y: center.y, width: 4, height: 10))
        context.fill(trunk, with: .color(Color(red: 0.40, green: 0.28, blue: 0.16)))
        let leaves = Path(ellipseIn: CGRect(x: center.x - 11, y: center.y - 18, width: 22, height: 22))
        context.fill(leaves, with: .color(Color(red: 0.16, green: 0.40, blue: 0.19)))
    }

    private func drawHut(in context: GraphicsContext, size: CGSize, at position: CGPoint, color: Color) {
        let cx = position.x * size.width
        let baseY = position.y * size.height
        let bodyWidth: CGFloat = 26
        let bodyHeight: CGFloat = 17
        let bodyTop = baseY - bodyHeight

        var shadow = Path()
        shadow.addEllipse(in: CGRect(x: cx - bodyWidth / 2 - 3, y: baseY + 1, width: bodyWidth + 6, height: 8))
        context.fill(shadow, with: .color(.black.opacity(0.26)))

        let body = Path(CGRect(x: cx - bodyWidth / 2, y: bodyTop, width: bodyWidth, height: bodyHeight))
        context.fill(body, with: .color(Color(red: 0.85, green: 0.77, blue: 0.61)))

        var roof = Path()
        roof.move(to: CGPoint(x: cx - bodyWidth / 2 - 4, y: bodyTop + 1))
        roof.addLine(to: CGPoint(x: cx, y: bodyTop - 15))
        roof.addLine(to: CGPoint(x: cx + bodyWidth / 2 + 4, y: bodyTop + 1))
        roof.closeSubpath()
        context.fill(roof, with: .color(color))

        var roofShade = Path()
        roofShade.move(to: CGPoint(x: cx, y: bodyTop - 15))
        roofShade.addLine(to: CGPoint(x: cx + bodyWidth / 2 + 4, y: bodyTop + 1))
        roofShade.addLine(to: CGPoint(x: cx + 3, y: bodyTop + 1))
        roofShade.closeSubpath()
        context.fill(roofShade, with: .color(.black.opacity(0.18)))

        let door = Path(CGRect(x: cx - 3.5, y: baseY - 9, width: 7, height: 9))
        context.fill(door, with: .color(Color(red: 0.29, green: 0.21, blue: 0.13)))
    }

    private func drawTownHall(in context: GraphicsContext, size: CGSize, at position: CGPoint) {
        let cx = position.x * size.width
        let baseY = position.y * size.height
        let bodyWidth: CGFloat = 78
        let bodyHeight: CGFloat = 34
        let bodyTop = baseY - bodyHeight

        var shadow = Path()
        shadow.addEllipse(in: CGRect(x: cx - bodyWidth / 2 - 6, y: baseY + 2, width: bodyWidth + 12, height: 12))
        context.fill(shadow, with: .color(.black.opacity(0.28)))

        let body = Path(CGRect(x: cx - bodyWidth / 2, y: bodyTop, width: bodyWidth, height: bodyHeight))
        context.fill(body, with: .color(Color(red: 0.81, green: 0.76, blue: 0.65)))

        let windowLeft = Path(CGRect(x: cx - bodyWidth / 2 + 11, y: bodyTop + 10, width: 9, height: 11))
        let windowRight = Path(CGRect(x: cx + bodyWidth / 2 - 20, y: bodyTop + 10, width: 9, height: 11))
        context.fill(windowLeft, with: .color(Color(red: 0.23, green: 0.18, blue: 0.13)))
        context.fill(windowRight, with: .color(Color(red: 0.23, green: 0.18, blue: 0.13)))

        let door = Path(CGRect(x: cx - 8, y: baseY - 16, width: 16, height: 16))
        context.fill(door, with: .color(Color(red: 0.29, green: 0.21, blue: 0.13)))

        var roof = Path()
        roof.move(to: CGPoint(x: cx - bodyWidth / 2 - 8, y: bodyTop + 2))
        roof.addLine(to: CGPoint(x: cx, y: bodyTop - 22))
        roof.addLine(to: CGPoint(x: cx + bodyWidth / 2 + 8, y: bodyTop + 2))
        roof.closeSubpath()
        context.fill(roof, with: .color(Color(red: 0.46, green: 0.49, blue: 0.52)))

        var roofShade = Path()
        roofShade.move(to: CGPoint(x: cx, y: bodyTop - 22))
        roofShade.addLine(to: CGPoint(x: cx + bodyWidth / 2 + 8, y: bodyTop + 2))
        roofShade.addLine(to: CGPoint(x: cx + 5, y: bodyTop + 2))
        roofShade.closeSubpath()
        context.fill(roofShade, with: .color(Color(red: 0.34, green: 0.36, blue: 0.38)))

        var pole = Path()
        pole.move(to: CGPoint(x: cx, y: bodyTop - 22))
        pole.addLine(to: CGPoint(x: cx, y: bodyTop - 36))
        context.stroke(pole, with: .color(Color(red: 0.23, green: 0.18, blue: 0.13)), lineWidth: 2)

        var flag = Path()
        flag.move(to: CGPoint(x: cx, y: bodyTop - 36))
        flag.addLine(to: CGPoint(x: cx + 12, y: bodyTop - 32))
        flag.addLine(to: CGPoint(x: cx, y: bodyTop - 28))
        flag.closeSubpath()
        context.fill(flag, with: .color(Color(red: 0.91, green: 0.64, blue: 0.24)))
    }

    private func drawWatchtower(in context: GraphicsContext, size: CGSize, at position: CGPoint) {
        let cx = position.x * size.width
        let baseY = position.y * size.height
        let width: CGFloat = 16
        let height: CGFloat = 52
        let top = baseY - height

        var shadow = Path()
        shadow.addEllipse(in: CGRect(x: cx - width / 2 - 5, y: baseY + 1, width: width + 10, height: 8))
        context.fill(shadow, with: .color(.black.opacity(0.26)))

        let tower = Path(CGRect(x: cx - width / 2, y: top, width: width, height: height))
        context.fill(tower, with: .color(Color(red: 0.54, green: 0.46, blue: 0.35)))

        let platform = Path(CGRect(x: cx - width / 2 - 4, y: top - 6, width: width + 8, height: 8))
        context.fill(platform, with: .color(Color(red: 0.42, green: 0.35, blue: 0.26)))

        var roof = Path()
        roof.move(to: CGPoint(x: cx - width / 2 - 6, y: top - 6))
        roof.addLine(to: CGPoint(x: cx, y: top - 22))
        roof.addLine(to: CGPoint(x: cx + width / 2 + 6, y: top - 6))
        roof.closeSubpath()
        context.fill(roof, with: .color(Color(red: 0.35, green: 0.25, blue: 0.14)))
    }

    private func drawWell(in context: GraphicsContext, size: CGSize, at position: CGPoint) {
        let cx = position.x * size.width
        let baseY = position.y * size.height

        var shadow = Path()
        shadow.addEllipse(in: CGRect(x: cx - 14, y: baseY + 1, width: 28, height: 8))
        context.fill(shadow, with: .color(.black.opacity(0.24)))

        var roof = Path()
        roof.move(to: CGPoint(x: cx - 12, y: baseY - 22))
        roof.addLine(to: CGPoint(x: cx, y: baseY - 32))
        roof.addLine(to: CGPoint(x: cx + 12, y: baseY - 22))
        roof.closeSubpath()
        context.fill(roof, with: .color(Color(red: 0.42, green: 0.30, blue: 0.16)))

        var posts = Path()
        posts.move(to: CGPoint(x: cx - 10, y: baseY - 10))
        posts.addLine(to: CGPoint(x: cx - 6, y: baseY - 22))
        posts.move(to: CGPoint(x: cx + 10, y: baseY - 10))
        posts.addLine(to: CGPoint(x: cx + 6, y: baseY - 22))
        context.stroke(posts, with: .color(Color(red: 0.35, green: 0.26, blue: 0.15)), lineWidth: 2)

        let stones = Path(ellipseIn: CGRect(x: cx - 11, y: baseY - 12, width: 22, height: 16))
        context.fill(stones, with: .color(Color(red: 0.55, green: 0.55, blue: 0.55)))

        let water = Path(ellipseIn: CGRect(x: cx - 6, y: baseY - 9, width: 12, height: 8))
        context.fill(water, with: .color(Color(red: 0.23, green: 0.35, blue: 0.39)))
    }
}
