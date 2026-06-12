import UIKit
import SnapKit

class AppleDevicesViewController: UIViewController {
    
    private let deviceIcons = [
        "airpodspro", "laptopcomputer", "desktopcomputer", "applewatch", "homepod", "iphone", "ipad", "tv"
    ]
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 20
        layout.itemSize = CGSize(width: 60, height: 60)
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .systemBackground
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupCollectionView()
    }
}

private extension AppleDevicesViewController {
    func setupCollectionView() {
        
        view.backgroundColor = .white
        view.addSubview(collectionView)
        
        collectionView.frame = CGRect(x: 0, y: 100, width: view.frame.width, height: 80)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(AppleDeviceCell.self, forCellWithReuseIdentifier: "AppleDeviceCell")
    }
}

extension AppleDevicesViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        deviceIcons.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AppleDeviceCell", for: indexPath) as! AppleDeviceCell
        cell.configure(with: deviceIcons[indexPath.item])
        return cell
    }
}

extension AppleDevicesViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
}

