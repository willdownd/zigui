//
//  RecommendVC.swift
//  ZiGui
//
//  Created by kys-10 on 2023/4/22.
//

import UIKit
import Kingfisher

private let kContentCellID = "kContentCellID"

class RecommendVC: UIViewController {

    private lazy var collectionView : UICollectionView = {
        let layout = WaterfallLayout()
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        layout.minimumInteritemSpacing = 10
        layout.minimumLineSpacing = 10
        layout.dataSource = self
        let collectionView = UICollectionView(frame: self.view.bounds, collectionViewLayout: layout)
        collectionView.register(UINib(nibName: "NewCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: kContentCellID)
        view.addSubview(collectionView)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = UIColor.white
      //  collectionView.isUserInteractionEnabled = true
        return collectionView
    }()
    
    private lazy var cellCount : Int = 10
    var date: [Model] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.InitData()
        self.setupNavigationBar()
    

    }

  private func setupNavigationBar(){
      // left NavgationBar
      let btn = UIButton(frame: CGRect(x: 0, y: 0, width: 40, height: 40))
      btn.setImage(UIImage.init(named: "btn_sousuo_normal"), for: UIControl.State.normal)
      btn.setImage(UIImage.init(named: "btn_sousuo_selected"), for: UIControl.State.highlighted)
      let Item1 = UIBarButtonItem.init(customView: btn)
      navigationItem.leftBarButtonItem = Item1
      //re
      let btn2 = UIButton(frame: CGRect(x: 0, y: 0, width: 40, height: 40))
      btn2.setImage(UIImage.init(named: "btn_direction_normal"), for: UIControl.State.normal)
      btn2.setImage(UIImage.init(named: "btn_direction_selected"), for: UIControl.State.highlighted)
      let Item2 = UIBarButtonItem.init(customView: btn2)
      navigationItem.rightBarButtonItem = Item2
    }
    
    
    func InitData(){
        let images: [String] = ["store1","store2","store3","store4","store5","store6","store7","store8","store9","store10","store11","store12","store13","store14"]

   
        for a in 0..<images.count{
            let _imageView = UIImage(named: images[a])
            let temModel = Model.init()
            temModel.image = _imageView
            date.append(temModel)
            self.collectionView.reloadData()
        }
    }
   
    
    
}
extension RecommendVC : UICollectionViewDataSource,UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.date.count
    }
    
 
    //MARK: - --- 点击事件
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        let vc = Controller()
//        self.navigationController?.pushViewController(vc, animated: true)
        collectionView.reloadData()
    }
    
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: kContentCellID, for: indexPath) as! NewCollectionViewCell
        if let temimage = self.date[indexPath.row].image {
            cell.imgeView.image = temimage
        } else {
            cell.imgeView.image = Image.init(named: "head.jpg")
        }
        if indexPath.item == self.date.count - 1 {
            for index in 0...5 {
                
                self.date.append(self.date[index])
            }
            DispatchQueue.global().asyncAfter(deadline: DispatchTime.now() + 0.2) {
                     DispatchQueue.main.sync {
                        self.InitData()
                     }
                 }
                 print("加载")
             }
        return cell
    }
}


extension RecommendVC : WaterfallLayoutDataSource {
    func waterfallLayout(_ layout: WaterfallLayout, indexPath: IndexPath) -> CGFloat {
        let temSize = self.date[indexPath.row]
        
        if (temSize.image != nil) {
            let Image = temSize.image
            let scale:CGFloat = (Image?.size.height ?? 200) / (Image?.size.width ?? 1)
            
            return  scale
        }
        return 1
    }
    
    func numberOfColsInWaterfallLayout(_ layout : WaterfallLayout) -> Int{
        return 2
    }
}




