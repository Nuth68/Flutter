Map<String,int> classifyScore(List<int> scores){
  final gradeCounts ={
    'A':0,
    'B':0,
    'C':0,
    'D':0,
    'E':0,
    'F':0
  };
  for (var score in scores){
    String grade  = switch(score){
      >= 90 => 'A',
      >= 80 => 'B',
      >= 70 => 'C',
      >= 60 => 'D',
      >= 50 => 'E',
      _ => 'F'
      
    };
    gradeCounts[grade] = gradeCounts[grade]!+1;
  }
  return gradeCounts;
}