import '../models/food.dart';

// Dữ liệu demo cho danh sách món ăn vặt
class MockFoodData {
  static List<Food> getFoods() {
    return [
      Food(
        id: '1',
        name: 'Khoai Tây Chiên Phô Mai',
        description: 'Khoai tây chiên giòn rụm phủ phô mai cheddar tan chảy, thơm béo hấp dẫn.',
        price: 45000,
        imageUrl: 'https://cdn2.fptshop.com.vn/unsafe/1920x0/filters:format(webp):quality(75)/2023_9_28_638315154313184024_cach-lam-khoai-tay-chien-1.JPG',  // kiểm tra đường link
        category: 'Chiên',
        rating: 4.8,
        preparationTime: 10,
      ),
      Food(
        id: '2',
        name: 'Trà Sữa Trân Châu Đường Đen',
        description: 'Trà sữa vị ngọt thanh với trân châu đường đen dai ngon, mát lạnh sảng khoái.',
        price: 49000,
        imageUrl: 'https://lypham.vn/wp-content/uploads/2024/10/cach-nau-tra-sua-tran-chau-duong-den.jpg',  // ví dụ link trà sữa
        category: 'Đồ Uống',
        rating: 4.9,
        preparationTime: 7,
      ),
      Food(
        id: '3',
        name: 'Bánh Tráng Trộn',
        description: 'Bánh tráng dẻo trộn cùng bò khô, trứng cút, hành phi và nước mắm tắc chua cay.',
        price: 30000,
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBWAxfGjDf7s67Z52bR9TeVkFuyIo7QRwINg&s',  
        category: 'Đường Phố',
        rating: 4.7,
        preparationTime: 5,
      ),
      Food(
        id: '4',
        name: 'Xiên Que Nướng',
        description: 'Các loại xiên cá viên, bò viên, xúc xích nướng than thơm lừng, chấm tương ớt.',
        price: 25000,
        imageUrl: 'https://images.unsplash.com/photo-1737140790438-a6a942cabd6c?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=627',  
        category: 'Nướng',
        rating: 4.8,
        preparationTime: 8,
      ),
      Food(
        id: '5',
        name: 'Bánh Mì Que Pate',
        description: 'Bánh mì que giòn rụm, nhân pate béo ngậy, thêm tương ớt và dưa leo giòn.',
        price: 20000,
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTlTLsMeo4ky9PAoZdsr2Wj2d9v36FW7odgYA&s',  
        category: 'Bánh',
        rating: 4.6,
        preparationTime: 5,
      ),
      Food(
        id: '6',
        name: 'Cá Viên Chiên',
        description: 'Cá viên chiên giòn tan, chấm cùng tương ớt hoặc tương me đậm đà hương vị.',
        price: 25000,
        imageUrl: 'https://cdn2.fptshop.com.vn/unsafe/1920x0/filters:format(webp):quality(75)/ca_vien_chien_bao_nhieu_calo_71a1990175.jpg',  
        category: 'Chiên',
        rating: 4.7,
        preparationTime: 6,
      ),
      Food(
        id: '7',
        name: 'Xoài Lắc Muối Ớt',
        description: 'Xoài chua giòn lắc cùng muối ớt tôm và đường tạo vị mặn ngọt cay hấp dẫn.',
        price: 35000,
        imageUrl: 'https://cdn2.fptshop.com.vn/unsafe/1920x0/filters:format(webp):quality(75)/xoai_lac_01_fc31e059b5.jpg',  
        category: 'Trái Cây',
        rating: 4.8,
        preparationTime: 5,
      ),
      Food(
        id: '8',
        name: 'Chè Thái Sầu Riêng',
        description: 'Chè Thái với thạch rau câu, trái cây, sầu riêng và nước cốt dừa thơm béo.',
        price: 40000,
        imageUrl: 'https://cdn2.fptshop.com.vn/unsafe/1920x0/filters:format(webp):quality(75)/2024_1_24_638416951527681371_cach-lam-che-thai.png',  
        category: 'Tráng Miệng',
        rating: 4.9,
        preparationTime: 10,
      ),
    ];
  }

  // Danh mục món ăn vặt
  static List<String> getCategories() {
    return [
      'Tất cả',
      'Chiên',
      'Nướng',
      'Đường Phố',
      'Bánh',
      'Trái Cây',
      'Đồ Uống',
      'Tráng Miệng',
    ];
  }
}
