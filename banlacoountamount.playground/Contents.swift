struct BankAccount{
    var debitBalance = 0
    var creditBalance = 0
     let creditLimit = 100
    var debitBalanceInfo : String {
        "Debit Balance: ₹\(debitBalance)"
    }
    var availableCredit: Int {
        creditLimit + creditBalance
    }
    
    var creditBalanceInfo : String {
        "Available Credit ₹\(availableCredit)"
    }
    // function for debosti amount in bank
    mutating func debitDeposit(_ amount: Int){
        debitBalance += amount
        print("Debit Deposit ₹\(amount). \(debitBalanceInfo)")
    }
     // withdrawal func
    mutating func debitWithdrawal(_ amount: Int){
        
        if amount>debitBalance {
            print("Insufficient funds to withdraw ₹\(amount). \(debitBalanceInfo)")
        } else {
            debitBalance -= amount
            print("Debit withdraw ₹\(amount). \(debitBalanceInfo)")
        }
    }
    mutating func creditDeposit(_ amount: Int){
        creditBalance += amount
        print(" Credit Deposit: ₹\(amount).\(creditBalanceInfo)")
        if creditBalance == 0 {
            print("Paid Off Credit Balance")
        }else if creditBalance > 0 {
            print("Overpaid Credit Balance")
        }
    }
    
    mutating func creditWithdrawal (_ amount : Int){
        if amount > availableCredit {
            print("Insufficient Credit to Withdraw ₹ \(amount) . \(creditBalanceInfo)")
        }else {
            creditBalance -= amount
            print("Credit Withdraw ₹ \(amount). \(creditBalanceInfo)")
        }
    }
}

// now call function
// the struct in variable to safer copy not aafect original
var banACcount = BankAccount()
print(banACcount.debitBalanceInfo)
banACcount.debitDeposit(100)
banACcount.debitWithdrawal(10)
banACcount.debitWithdrawal(41)

// check credit function by call and eneter hard value
print(banACcount.creditBalanceInfo)
banACcount.creditWithdrawal(101)
banACcount.creditWithdrawal(100)
banACcount.creditDeposit(500)
banACcount.creditDeposit(10)


