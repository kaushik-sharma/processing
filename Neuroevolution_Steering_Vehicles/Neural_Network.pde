float sigmoid(float x) {
  return 1 / (1 + (float) Math.exp(-x));
}

float dsigmoid(float y) {
  return y * (1 - y);
}

float tanh(float x) {
  return (float) Math.tanh(x);
}

float dtanh(float x) {
  return 1 / pow((float) Math.cosh(x), 2);
}

class NeuralNetwork {
  int inputNodes, 
    hiddenNodes, 
    outputNodes;

  float LearningRate = 0.1;

  Matrix IHWeights, 
    HOWeights, 
    Hbias, 
    Obias, 
    input, 
    hidden, 
    output;

  NeuralNetwork(NeuralNetwork copy) {
    this.inputNodes = copy.inputNodes;
    this.hiddenNodes = copy.hiddenNodes;
    this.outputNodes = copy.outputNodes;

    this.IHWeights = copy.IHWeights.copy();
    this.HOWeights = copy.HOWeights.copy();
    this.Hbias = copy.Hbias.copy();
    this.Obias = copy.Obias.copy();
  }

  NeuralNetwork(int input, int hidden, int output) {
    this.inputNodes = input;
    this.hiddenNodes = hidden;
    this.outputNodes = output;

    this.IHWeights = Matrix.random(this.hiddenNodes, this.inputNodes);
    this.HOWeights = Matrix.random(this.outputNodes, this.hiddenNodes);
    this.Hbias = Matrix.random(this.hiddenNodes, 1);
    this.Obias = Matrix.random(this.outputNodes, 1);
  }

  NeuralNetwork(int input, int hidden, int output, float lr) {
    this(input, hidden, output);
    setLearingRate(lr);
  }

  NeuralNetwork copy() {
    return new NeuralNetwork(this);
  }


  float mut(float val, float rate) {
    if (random(1) > rate) {
      return val + randomGaussian() * 0.1;
    } else {
      return val;
    }
  }

  void mutate(float rate) {
    for (int i = 0; i < this.IHWeights.rows; i++) {
      for (int j = 0; j < this.IHWeights.cols; j++) {
        float val = this.IHWeights.values[i][j];
        this.IHWeights.values[i][j] = mut(val, rate);
      }
    }

    for (int i = 0; i < this.HOWeights.rows; i++) {
      for (int j = 0; j < this.HOWeights.cols; j++) {
        float val = this.HOWeights.values[i][j];
        this.HOWeights.values[i][j] = mut(val, rate);
      }
    }

    for (int i = 0; i < this.Hbias.rows; i++) {
      for (int j = 0; j < this.Hbias.cols; j++) {
        float val = this.Hbias.values[i][j];
        this.Hbias.values[i][j] = mut(val, rate);
      }
    }

    for (int i = 0; i < this.Obias.rows; i++) {
      for (int j = 0; j < this.Obias.cols; j++) {
        float val = this.Obias.values[i][j];
        this.Obias.values[i][j] = mut(val, rate);
      }
    }
  }

  void setLearingRate(float rate) {
    this.LearningRate = rate;
  }

  float[] feedForward(float[] inputArray) {
    this.input = Matrix.FromArray(inputArray);

    //generating hidden inputs
    this.hidden = Matrix.Product(this.IHWeights, this.input);
    this.hidden.add(this.Hbias);

    //activation function for hidden nodes!
    for (int i = 0; i < this.hidden.rows; i++) {
      for (int j = 0; j < this.hidden.cols; j++) {
        float val = this.hidden.values[i][j];
        this.hidden.values[i][j] = sigmoid(val);
      }
    }

    //generating hidden output
    this.output = Matrix.Product(this.HOWeights, this.hidden);
    this.output.add(this.Obias);

    //activation function for ouput nodes!
    for (int i = 0; i < this.output.rows; i++) {
      for (int j = 0; j < this.output.cols; j++) {
        float val = this.output.values[i][j];
        this.output.values[i][j] = sigmoid(val);
      }
    }

    //generating the output array
    return this.output.toArray();
  }

  void train(float[] inputArray, float[] targetArray) {
    feedForward(inputArray);

    Matrix targets = Matrix.FromArray(targetArray);
    Matrix outputErrors = Matrix.subtract(targets, this.output);

    //java version of matrix map function
    Matrix gradient = this.output.copy();
    for (int i = 0; i < gradient.rows; i++) {
      for (int j = 0; j < gradient.cols; j++) {
        float val = gradient.values[i][j];
        gradient.values[i][j] = dsigmoid(val);
      }
    }

    gradient.multiply(outputErrors);  //elementWise
    gradient.multiply(this.LearningRate);  //Scalar

    Matrix hiddenT = Matrix.transpose(this.hidden);
    Matrix DHOWeights = Matrix.Product(gradient, hiddenT);

    this.HOWeights.add(DHOWeights);

    this.Obias.add(gradient);

    Matrix HOWeightsT = Matrix.transpose(this.HOWeights);
    Matrix hiddenErrors = Matrix.Product(HOWeightsT, outputErrors);

    //java version of matrix map function
    Matrix hiddenGradient = hidden.copy();
    for (int i = 0; i < hiddenGradient.rows; i++) {
      for (int j = 0; j < hiddenGradient.cols; j++) {
        float val = hiddenGradient.values[i][j];
        hiddenGradient.values[i][j] = dsigmoid(val);
      }
    }

    hiddenGradient.multiply(hiddenErrors);
    hiddenGradient.multiply(this.LearningRate);

    Matrix inputT = Matrix.transpose(this.input);
    Matrix DIHWeights = Matrix.Product(hiddenGradient, inputT);

    this.IHWeights.add(DIHWeights);
    this.Hbias.add(hiddenGradient);
  }
}