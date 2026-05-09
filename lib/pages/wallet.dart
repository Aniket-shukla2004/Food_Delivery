import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:food_delivery/service/database.dart';
import 'package:food_delivery/service/shared_pref.dart';
import 'package:food_delivery/widget/widget_support.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
class Wallet extends StatefulWidget {
  const Wallet({super.key});

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  String? wallet,id;
  int? add;

  getthesharedpref() async{
    wallet = await SharedPreferenceHelper().getUserWallet();
    id = await SharedPreferenceHelper().getUserId();
    print("Fetched Wallet: $wallet");
    print("Fetched ID: $id");
    setState(() {

    });
  }

  ontheload() async{
    await getthesharedpref();
    print("Wallet after loading: $wallet");
    print("User ID after loading: $id");
    setState(() {

    });
  }

  late Razorpay _razorpay;
  var amount = 0;
  TextEditingController amtController = TextEditingController();

  void _handlePaymentSuccess(PaymentSuccessResponse response) async{
    // Do something when payment succeeds
    Fluttertoast.showToast(msg: "Payment Success");
    add = (wallet != null ? int.parse(wallet!) : 0) + amount;

    await SharedPreferenceHelper().saveUserWallet(add.toString());
    await DatabaseMethods().UpdateUserWallet(id!, add.toString());

    setState(() {
      wallet = add.toString();
    });
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    // Do something when payment fails
    Fluttertoast.showToast(msg: "Payment Failed");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _razorpay.clear();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    ontheload();
  }

  void makePayment(int amt) async{
    amount = amt;
    var options = {
      'key': 'rzp_test_CBIrZfwVtVbYg9',
      'amount': amt*100,
      'name': 'Food Delivery',
      'description': 'Fast Foods Service',
      'prefill': {
        'contact': '1234567812',
        'email': 'test@gmail.com'
      }
    };
    _razorpay.open(options);
    // add = int.parse(wallet!)+amount;
    // await SharedPreferenceHelper().saveUserWallet(add.toString());
    // await DatabaseMethods().UpdateUserWallet(id!, add.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: wallet==null? Center(child: CircularProgressIndicator()): Container(
        margin: EdgeInsets.only(top: 60.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Material(
              elevation: 2.0,
              child: Container(
                padding: EdgeInsets.only(bottom: 10.0),
                child: Center(
                    child: Text("Wallet",style: AppWidget
                        .HeadlineTextFeildStyle(),),
                ),
              ),
            ),
            SizedBox(height: 30.0,),
            Container(
              padding: EdgeInsets.symmetric(vertical: 10.0,horizontal: 10.0),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Color(0xFFF2F2F2),
              ),
              child: Row(
                children: [
                  Image.asset("images/wallet.png",height: 60,width: 60,fit:
                  BoxFit.cover,),
                  SizedBox(width: 40.0,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Your Wallet",style: AppWidget.LightTextFeildStyle(),),
                      SizedBox(height: 5.0,),
                      Text("\$${wallet!}",style: AppWidget.boldTextFeildStyle(),),

                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.0,),
            Padding(
              padding: const EdgeInsets.only(left: 20.0,),
              child: Text("Add money",style: AppWidget.semiBoldTextFeildStyle(),),
            ),
            SizedBox(height: 10.0,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () async{
                    makePayment(100);
                    await getthesharedpref();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 2,
                        color: Color(0xFFE9E2E2),
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text("\$"+"100",style: AppWidget.semiBoldTextFeildStyle(),),
                  ),
                ),
                GestureDetector(
                  onTap: () async{
                    makePayment(500);
                    await getthesharedpref();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xFFE9E2E2),
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text("\$"+"500",style: AppWidget
                        .semiBoldTextFeildStyle(),),
                  ),
                ),
                GestureDetector(
                  onTap: () async{
                    makePayment(1000);
                    await getthesharedpref();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xFFE9E2E2),
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text("\$"+"1000",style: AppWidget
                        .semiBoldTextFeildStyle(),),
                  ),
                ),
                GestureDetector(
                  onTap: () async{
                    makePayment(2000);
                    await getthesharedpref();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xFFE9E2E2),
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text("\$"+"2000",style: AppWidget
                        .semiBoldTextFeildStyle(),),
                  ),
                ),
              ],
            ),
            SizedBox(height: 50.0,),
            GestureDetector(
              onTap: () {
                showDialog(context: context, builder: (context) {
                  return AlertDialog(
                    actions: [
                      SizedBox(height: 10,),
                      Center(
                        child: Text("Add Money",style: AppWidget
                            .HeadlineTextFeildStyle(),),
                      ),
                      SizedBox(height: 30,),
                      TextField(
                        controller: amtController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "Enter amount",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      SizedBox(height: 20,),
                      GestureDetector(
                        onTap: () async{
                          if(amtController.text.isNotEmpty) {
                            amount = int.parse(amtController.text);
                            makePayment(amount);
                            await getthesharedpref();
                            amtController.clear();
                            Navigator.of(context).pop();
                          }
                          else {
                            Fluttertoast.showToast(msg: "Please enter amount");
                          }

                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 20.0),
                          padding: EdgeInsets.symmetric(vertical: 12.0),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: Color(0xFF008080),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text("Add Money",style: TextStyle(color: Colors.white,
                              fontSize: 18.0,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                            ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
                );
              },
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 20.0),
                padding: EdgeInsets.symmetric(vertical: 12.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Color(0xFF008080),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text("Add Money",style: TextStyle(color: Colors.white,
                      fontSize: 18.0,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                  ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
