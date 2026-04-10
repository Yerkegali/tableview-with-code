//
//  TableViewCell.swift
//  tableView-with-code
//
//  Created by Yerkegali Abubakirov on 10.04.2026.
//

import UIKit
import SnapKit

class TableViewCell: UITableViewCell {

    lazy var filmname: UILabel = {
        let l = UILabel()
        return l
    }()
    
    lazy var filmImage: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        setupUI()

    }
    
    func setupUI() {
        self.addSubview(filmname)
        self.addSubview(filmImage)
        
        filmImage.snp.makeConstraints { (make) in
            make.top.equalTo(safeAreaLayoutGuide).offset(0)
            make.leading.equalTo(safeAreaLayoutGuide).offset(20)
            make.height.equalTo(94)
            make.width.equalTo(74)
        }
        
        filmname.snp.makeConstraints { (make) in
            make.centerY.equalTo(filmImage)
            make.leading.equalTo(filmImage.snp.trailing).offset(20)
        }
        
    }

    func configureCell(film: Film) {
        filmname.text = film.name
        filmImage.image = UIImage(named: film.imageName)
    }
}
