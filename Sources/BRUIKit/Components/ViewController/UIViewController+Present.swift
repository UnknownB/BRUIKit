//
//  UIViewController+Present.swift
//  BRUIKit
//
//  Created by BR on 2025/10/9.
//

import BRFoundation
import UIKit


@MainActor
public extension BRWrapper where Base: UIViewController {
    
    
    
    /// 從指定的 `UIViewController` present
    func show(in viewController: UIViewController?, animated: Bool = true, completion: (() -> Void)? = nil) {
        guard canPresent(in: viewController) else {
            return
        }
        viewController?.present(base, animated: animated, completion: completion)
    }
    
    
    /// 從指定的 `UIViewController` present full screen 模式
    func showFullScreen(in viewController: UIViewController?, animated: Bool = true, completion: (() -> Void)? = nil) {
        guard canPresent(in: viewController) else {
            return
        }
        base.br.modalPresentationStyle(.fullScreen)
        viewController?.present(base, animated: animated, completion: completion)
    }
    
    
    private func canPresent(in viewController: UIViewController?) -> Bool {
        guard let viewController else {
            #BRLog(.ui, .error, "present 失敗，目標是 nil: \(type(of: base))")
            return false
        }
        
        guard viewController !== base else {
            #BRLog(.ui, .error, "present 失敗，不能 present 自己: \(type(of: base))")
            return false
        }
        
        guard base.presentingViewController == nil else {
            #BRLog(.ui, .error, "present 失敗，已經顯示中: \(type(of: base))")
            return false
        }
        
        return true
    }

    
}
