//
//  ViewController.swift
//  GlassViewOpacityBug
//
//  Created by Nishan Bende on 25/11/25.
//

import UIKit

class ViewController: UIViewController {

  private var glassEffectView = UIVisualEffectView()

  override func viewDidLoad() {
    super.viewDidLoad()

    view.backgroundColor = .systemBlue

    glassEffectView.frame = CGRect(x: 50, y: 200, width: 300, height: 200)
    glassEffectView.effect = UIGlassEffect(style: .clear)
    glassEffectView.layer.opacity = 0

    view.addSubview(glassEffectView)

    let button = UIButton(type: .system)
    button.setTitle("Change Opacity", for: .normal)
    button.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
    button.backgroundColor = .white
    button.setTitleColor(.black, for: .normal)
    button.layer.cornerRadius = 10
    button.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(button)

    NSLayoutConstraint.activate([
      button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
      button.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -50),
      button.widthAnchor.constraint(equalToConstant: 200),
      button.heightAnchor.constraint(equalToConstant: 50)
    ])

    button.addTarget(self, action: #selector(handleTap), for: .touchUpInside)
  }

  @objc private func handleTap() {
    self.glassEffectView.layer.opacity = 1
  }
}

