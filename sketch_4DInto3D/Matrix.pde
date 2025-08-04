PVector v = new PVector(100, 75, 50);

PVector matmul(float[][] a, P4Vector v) {
  float[][] m = vecToMatrix(v);
  return matrixToVec(matmul(a, m));
}

P4Vector matmul(float[][] a, P4Vector v, boolean fourth) {
  float[][] m = vecToMatrix(v);
  if (fourth) {
    return matrixToVec4(matmul(a, m));
  } else {
    return null;
  }
}

float[][] matmul(float[][] a, float[][] b) {
  int rowsA = a.length;
  int colsA = a[0].length;
  int rowsB = b.length;
  int colsB = b[0].length;

  if (colsA != rowsB) {
    println("Invalid Order!");
    return null;
  }

  float[][] result = new float[rowsA][colsB];
  for (int i = 0; i < rowsA; i++) {
    for (int j = 0; j < colsB; j++) {
      float sum = 0;
      for (int k = 0; k < colsA; k++) {
        sum += a[i][k] * b[k][j];
      }
      result[i][j] = sum;
    }
  }

  return result;
}

void logMatrix(float[][] m) {
  int rows = m.length;
  int cols = m[0].length;
  println(rows + "x" + cols);
  println("---------------");
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      print(m[i][j] + " ");
    }
    println();
  }
  println();
}

float[][] vecToMatrix(P4Vector v) {
  float[][] m = new float[4][1];
  m[0][0] = v.x;
  m[1][0] = v.y;
  m[2][0] = v.z;
  m[3][0] = v.w;
  return m;
}

PVector matrixToVec(float[][] m) {
  PVector v = new PVector();
  v.x = m[0][0];
  v.y = m[1][0];
  v.z = m[2][0];
  return v;
}

P4Vector matrixToVec4(float[][] m) {
  P4Vector v = new P4Vector(0, 0, 0, 0);
  v.x = m[0][0];
  v.y = m[1][0];
  v.z = m[2][0];
  v.w = m[3][0];
  return v;
}
