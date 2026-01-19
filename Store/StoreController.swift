//
//  StoreController.swift
//  ZiGui
//
//  Created by mac os on 2023/4/14.
//

import UIKit

private let kPageTitleH:CGFloat = 40

class StoreController: UIViewController {
    
    //MARK:-懒加载属性
    private lazy var pageTitleView: PageTitleView = { [weak self] in
        let titles = ["推荐","娱乐","医疗","保健"]
        let titleView = PageTitleView.init(frame: CGRect.init(x: 0, y: kNavAndStateH, width: kScreenW, height: kPageTitleH), titles: titles)
        titleView.delegate = self
        return titleView
    }()
    
    private lazy var pageContentView: PageContentView = { [weak self] in
        let pageFrame : CGRect = CGRect.init(x: 0, y: kNavAndStateH + kPageTitleH, width: view.frame.width, height: kScreenH - kNavAndStateH - kTabBarH - kPageTitleH)
        
        var childVCs = [UIViewController]()
        let recommendVC = RecommendVC()
        childVCs.append(recommendVC)
        for i in 0..<3 {
            let vc = UIViewController()
            vc.view.backgroundColor = .white
//            vc.view.backgroundColor = UIColor.init(red: CGFloat(arc4random_uniform(255)), green: CGFloat(arc4random_uniform(255)), blue: CGFloat(arc4random_uniform(255)), alpha: 1)
            childVCs.append(vc)
        }
        
        let pageContentView = PageContentView.init(frame: pageFrame, childVC: childVCs, parentVC: self)
        pageContentView.delegate = self
        return pageContentView
    }()
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
//        return;
        // Do any additional setup after loading the view.
        view.addSubview(pageTitleView)
        view.addSubview(pageContentView)
        pageContentView.backgroundColor = .purple
        setupUI()
    }

//    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
//        navigationController?.pushViewController(SecondeController(), animated: true)
//    }

}

// MARK: -设置导航头部
extension StoreController{
    private func setupUI(){
        // 不要调整ScrollView的内边距
        automaticallyAdjustsScrollViewInsets = false
      
    }
   
}
// MARK: -PageTitleViewDelegate
extension StoreController : PageTitleViewDelegate{
    func pageTitleView(pageTitleView: PageTitleView, selected index: Int) {
        pageContentView.setCurrentIndex(currentIndex: index)
    }
}

extension StoreController : PageContentViewDelegate{
    func pageContentView(source sourceIndex: Int, target targetIndex: Int, process processNum: CGFloat) {
//        print(sourceIndex,processNum)
        pageTitleView.setCurrentIndex(sourceIndex: sourceIndex, targetIndex: targetIndex, process: processNum)
    }
}
