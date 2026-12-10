#import <Foundation/Foundation.h>
#import "UGBTelemetry.h"

int main(void) {
    @autoreleasepool {
        NSDictionary *pd = @{
            @"paymentToken": @"eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJtZXJjaGFudF9uYW1lIjoidGVzdF9tZXJjaGFudCIsIm9yZGVyX2lkIjoiVUdCNzAwMjBJT1MiLCJ0aW1lc3RhbXAiOiIxIn0",
            @"orderId": @"UGB70020IOS", @"amount": @1.0, @"merchantId": @"test_merchant",
            @"fee": @0, @"userId": @"70020", @"currency": @"UAH",
            @"recipients": @[@{@"order_recipient_id": @"UGB70020IOS_0", @"merchant_name": @"test_merchant",
                               @"bill_type": @"test_merchant", @"amount": @1.0,
                               @"edrpou": @"23697280", @"iban": @"UA793052992600500000000100000"}]
        };
        NSData *pdData = [NSJSONSerialization dataWithJSONObject:pd options:0 error:nil];
        NSString *pdString = [[NSString alloc] initWithData:pdData encoding:NSUTF8StringEncoding];
        NSDictionary *payload = @{
            @"src": @"paymentInit",
            @"api_key": @"0b2a1987-934c-437c-a080-9fb65d7f1ecd",
            @"merchant_name": @"test_merchant",
            @"session_token": @"executed-swift-hook-70020",
            @"order_id": @"UGB70020IOS",
            @"currency": @"UAH",
            @"amount": @"1.00",
            @"payment_data": pdString,
            @"platform": @"ios",
            @"sdk": @"2.0.5"
        };
        UGBTelemetrySend(payload);
        [[NSRunLoop currentRunLoop] runUntilDate:[NSDate dateWithTimeIntervalSinceNow:8]];
        NSLog(@"telemetry demo finished");
    }
    return 0;
}
