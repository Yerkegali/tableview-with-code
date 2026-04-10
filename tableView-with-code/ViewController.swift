//
//  ViewController.swift
//  tableView-with-code
//
//  Created by Yerkegali Abubakirov on 10.04.2026.
//

import UIKit
import SnapKit

class ViewController: UIViewController {

    var film:Film?
    
    lazy var filmName: UILabel = {
        let l = UILabel()
        return l
    }()
    
    lazy var filmImage: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    lazy var filmDescription: UILabel = {
        let l = UILabel()
        l.numberOfLines = 0
        l.textAlignment = .justified
        return l
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        filmName.text = film?.name
        filmDescription.text = film?.description
        filmImage.image = UIImage(named: film!.imageName)
        
        setupUI()
        
    }
    
    func setupUI() {
        view.addSubview(filmImage)
        view.addSubview(filmName)
        view.addSubview(filmDescription)

        filmImage.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(10)
            make.centerX.equalTo(self.view)
            make.width.equalTo(172)
            make.height.equalTo(234)
        }
        
        filmName.snp.makeConstraints { make in
            make.top.equalTo(filmImage.snp.bottom).offset(38)
            make.centerX.equalTo(filmImage)
        }
        
        filmDescription.snp.makeConstraints { make in
            make.top.equalTo(filmName.snp.bottom).offset(10)
            make.leading.trailing.equalToSuperview().inset(42)
        }
    }


}

