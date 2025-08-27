import UIKit

let i = Int.random(in: 1...10000)




enum numberError: Error {
    case short, obvious, noRoot
}
func checknumber( number: Int) throws -> Int {
    if number < 1 {
        throw numberError.short
        }
    else if number < 10000 {
        throw numberError.obvious
    }
    for i in 1...10000 {
        if (i * i) == number{
            print (i)
            return i
        }
    }
    throw numberError.noRoot
}
do {
    let response = try checknumber(number: 100)
} catch {
    print ("Error")
}



