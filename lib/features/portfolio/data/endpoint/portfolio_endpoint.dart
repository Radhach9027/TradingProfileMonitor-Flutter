import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'portfolio_endpoint.g.dart';

@RestApi()
abstract class PortfolioEndPoint {
  factory PortfolioEndPoint(Dio dio) = _PortfolioEndPoint;

  @GET("/c/60b7-70a6-4ee3-bae8")
  Future<HttpResponse<dynamic>> fetchPortfolio();
}
