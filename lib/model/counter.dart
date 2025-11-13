class Counter {
  final int valeur;
  
  Counter(this.valeur);

  Counter copywith(int? valeur){
    return Counter( valeur ?? this.valeur);
  }
}