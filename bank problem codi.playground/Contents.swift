class virtualBankSystem {
    // variable
    var accountType = ""
    // function one
    func welcomeCustomer(){
        print("Welcome to This Virtual Demo Bank System @Design By Naveen")
    }
    // function two
    func CustomerAccountOpening(){
        print("Choose Type Of Bank Account :")
        print("1. Saving Account ")
        print("2. Current Account ")
    }
    // func three // store user account type
    func makeAccount(numberPadKey: Int){
        print("The Selected Option is \(numberPadKey).")
        switch numberPadKey {
        case 1 :
            accountType = "saving"
        case 2 :
            accountType = "current"
        default :
            print("Not Respond , invalid input \(numberPadKey)")
            return
        }
        print("You have opened a \(accountType) account ")
    }
}


let virtualBankS = virtualBankSystem()
virtualBankS.welcomeCustomer()
// user repear while loop
repeat {
    // func call
    virtualBankS.CustomerAccountOpening()
    // \
    let numeberPadkey = Int.random(in: 1...3)
    virtualBankS.makeAccount(numberPadKey: numeberPadkey)
}while virtualBankS.accountType == ""
