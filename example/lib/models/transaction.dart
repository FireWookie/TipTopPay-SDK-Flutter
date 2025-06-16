class Transaction {
  final String transactionId;
  final String? cardHolderMessage;
  final String paReq;
  final String acsUrl;

  Transaction.fromJson(Map<String, dynamic> json)
      : transactionId = json['TransactionId'].toString(),
        cardHolderMessage = json['CardHolderMessage'],
        paReq = json['PaReq'],
        acsUrl = json['AcsUrl'];

  @override
  String toString() {
    return 'Transaction{transactionId: $transactionId, cardHolderMessage: $cardHolderMessage, paReq: $paReq, ascUrl: $acsUrl}';
  }
}