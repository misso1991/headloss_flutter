class Pipe {
  final String name;
  final double roughness;
  final double cCoefficient;

  Pipe({
    required this.name,
    required this.roughness,
    required this.cCoefficient,
  });
}

List<Pipe> pipeDatabase = [
  Pipe(name: "PVC", roughness: 0.0000015, cCoefficient: 150),
  Pipe(name: "Steel", roughness: 0.000045, cCoefficient: 120),
  Pipe(name: "PEHD", roughness: 0.000001, cCoefficient: 140),
];