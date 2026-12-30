//全局的常量
class GlobalConstants {
  static const String BASE_URL = "https://meikou-api.itheima.net";//基础地址
  static const int TIME_OUT = 10;//超时时间
  static const String SUCCESS_CODE ="1";//成功状态
  static const String TOKEN_KEY = "hm_shop_token";
}

//请求地址接口的常量
class HttpConstants {
  static const String BANNER_LIST = "/home/banner";//轮播图列表
  static const String CATEGORY_LIST = "/home/category";//分类列表
  static const String PRODUCT_LIST = "/hot/preference";//特惠推荐地址
  static const String IN_VOGUE_LIST = "/hot/inVogue";
  static const String ONE_STOP_LIST = "/hot/oneStop";
  static const String RECOMMEND_LIST="/home/recommend";
  static const String GUESS_LIST="/home/goods/guessLike";
  static const String LOGIN="/login";
  static const String USER_PROFILE = "/member/profile";
}