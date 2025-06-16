class PublicKey {
  final String key;
  final int version;

  PublicKey(this.key, this.version);

  PublicKey.fromJson(Map<String, dynamic> json):
        key = json['Pem'] as String,
        version = json['Version'] as int;

  @override
  String toString() {
    return 'PublicKey{Pem: $key, Version: $version}';
  }
}