int calculateLevel(int points) {
  return (points ~/ 100) + 1;
}

double levelProgress(int points) {
  return (points % 100) / 100;
}
