# Transfer
For transfer to work, we need to call the following endpoints before hand:

- Get banks
- Get sender account details
- Get beneficiary account details
- Get transaction reference
- Get session
- Get transaction statement
- Transfer

## Intra
```json
{
    "fromAccount": "1035679644",
    "uniqueSenderAccountId": "3567964",
    "fromClientId": "3430828",
    "fromClient": "Trade Lenda Com. Ltd-OLUWATOSIN TOLULOPE AYODELE",
    "fromSavingsId": "3567964",
    "fromBvn": "",
    "toClientId": "3478115",
    "toClient": "Trade Lenda Com. Ltd-ONAOLAPO CHIDERA OMOLORI",
    "toSavingsId": "3677407",
    "toSession": "3677407",
    "toBvn": "",
    "toAccount": "1036774072",
    "toBank": "999999",
    "amount": "50",
    "remark": "testing intra transfer again",
    "transferType": "intra",
    "reference": "Tradelenda- 112sse33343323d14",
    "metaData": {
        "userId": "637b02eedd469204743666f3",
        "transactionPin": "2580"
    }
}
```

## Inter
```json
{
    "fromAccount": "1035679644",
    "uniqueSenderAccountId": "3567964",
    "fromClientId": "3430828",
    "fromClient": "Trade Lenda Com. Ltd-OLUWATOSIN TOLULOPE AYODELE",
    "fromSavingsId": "3567964",
    "fromBvn": "",
    "toClientId": "",
    "toClient": "JESSE FINN DAN",
    "toSavingsId": "090110250122140049649107925244",
    "toSession": "090110250122140049649107925244",
    "toBvn": "22000000083",
    "toAccount": "9068814392",
    "toBank": "100004",
    "amount": "50",
    "remark": "testing inter transfer",
    "transferType": "inter",
    "reference": "Tradelenda- 112sse33343323d1532",
    "metaData": {
        "userId": "637b02eedd469204743666f3",
        "transactionPin": "2580"
    }
}
```

# Loan
For the loan to work, we'll do the following

- Submit docs 
- Get guaranter
- Apply for loan
- 


# Investment

# Bill payment