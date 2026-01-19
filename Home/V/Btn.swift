//
//  BtnItem.swift
//  ZiGui
//
//  Created by mac os on 2023/4/16.
//

import UIKit

class Btn: UIButton {
    //文字高度比例
    let kTitleRetio = 0.4

  
    override init(frame: CGRect) {
        super.init(frame: frame)
        //文字居中
        self.titleLabel?.textAlignment = NSTextAlignment.center
        //文字字体
        self.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        //图片的内容模式
        self.imageView?.contentMode = UIView.ContentMode.center
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: 调整内部imageview的frame
    override func imageRect(forContentRect contentRect: CGRect) -> CGRect {
        let imageX = 0
        let imageY = 0
        let imageHeight = contentRect.size.height * (1 - kTitleRetio)
        let imageWidth = contentRect.size.width
        return CGRect(x: Double(imageX), y: Double(imageY), width: imageWidth, height: imageHeight)
        
    }
    //MARK: 调整内部tabelview的frame
    override func titleRect(forContentRect contentRect: CGRect) -> CGRect {
        let titleX = 0
        let titleHeight = contentRect.size.height * kTitleRetio
        let titleY = contentRect.size.height - titleHeight - 4
        let titleWidth = contentRect.size.width
        return CGRect(x: Double(titleX), y: titleY, width: titleWidth, height: titleHeight)
    }

}

