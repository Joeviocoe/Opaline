// Compile with LegacyUIKit.swift and -D LEGACY_IOS9. Run on iOS 9 or 10.
import UIKit

for size in [CGSize(width: 768, height: 1024), CGSize(width: 320, height: 568)] {
    let page = UIView(frame: CGRect(origin: .zero, size: size))
    let player = UIView()
    let scroll = UIScrollView()
    let content = UIView()
    page.addSubview(player)
    page.addSubview(scroll)
    scroll.addSubview(content)
    for view in [player, scroll, content] {
        view.translatesAutoresizingMaskIntoConstraints = false
    }
    let aspect = player.heightAnchor.constraint(equalTo: player.widthAnchor, multiplier: 9.0 / 16)
    aspect.priority = UILayoutPriority(999)
    let edges = scroll.contentLayoutGuide
    NSLayoutConstraint.activate([
        player.topAnchor.constraint(equalTo: page.topAnchor, constant: 20),
        player.leadingAnchor.constraint(equalTo: page.leadingAnchor),
        player.trailingAnchor.constraint(equalTo: page.trailingAnchor),
        aspect,
        scroll.topAnchor.constraint(equalTo: player.bottomAnchor),
        scroll.leadingAnchor.constraint(equalTo: page.leadingAnchor),
        scroll.trailingAnchor.constraint(equalTo: page.trailingAnchor),
        scroll.bottomAnchor.constraint(equalTo: page.bottomAnchor),
        content.topAnchor.constraint(equalTo: edges.topAnchor),
        content.leadingAnchor.constraint(equalTo: edges.leadingAnchor),
        content.trailingAnchor.constraint(equalTo: edges.trailingAnchor),
        content.bottomAnchor.constraint(equalTo: edges.bottomAnchor),
        content.widthAnchor.constraint(equalTo: scroll.frameLayoutGuide.widthAnchor),
        content.heightAnchor.constraint(equalToConstant: 1600)
    ])
    page.layoutIfNeeded()
    precondition(player.bounds.height == size.width * 9 / 16)
    precondition(scroll.contentSize == CGSize(width: size.width, height: 1600))
}
