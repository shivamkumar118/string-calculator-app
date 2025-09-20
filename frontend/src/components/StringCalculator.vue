<template>
  <div class="string-calculator">
    <div class="calculator-modal">
      <div class="modal-content">
        <h1 class="title">String Calculator</h1>
        
        <div class="input-section">
          <label for="numbers-input" class="input-label">
            Enter numbers (comma-separated, newline-separated, or with custom delimiter):
          </label>
          <textarea
            id="numbers-input"
            v-model="inputNumbers"
            class="numbers-input"
            placeholder="Examples:&#10;1,2,3&#10;1\n2,3&#10;//;\n1;2;3"
            rows="4"
          ></textarea>
        </div>

        <div class="button-section">
          <button @click="calculate" class="calculate-btn" :disabled="isLoading">
            {{ isLoading ? 'Calculating...' : 'Calculate' }}
          </button>
          <button @click="clearInput" class="clear-btn">Clear</button>
        </div>

        <div class="result-section">
          <div v-if="result !== null" class="result success">
            <strong>Result:</strong> {{ result }}
          </div>
          <div v-if="error" class="result error">
            <strong>Error:</strong> {{ error }}
          </div>
        </div>

      </div>
    </div>
  </div>
</template>

<script>
import axios from 'axios'

export default {
  name: 'StringCalculator',
  data() {
    return {
      inputNumbers: '',
      result: null,
      error: null,
      isLoading: false
    }
  },
  methods: {
    async calculate() {
      if (this.inputNumbers.trim() === '') {
        this.inputNumbers = ''
      }
      
      this.isLoading = true
      this.error = null
      this.result = null

      try {
        const response = await axios.post('http://localhost:3000/api/calculator/add', {
          numbers: this.inputNumbers
        })
        
        this.result = response.data.result
      } catch (err) {
        if (err.response && err.response.data && err.response.data.error) {
          this.error = err.response.data.error
        } else {
          this.error = 'An unexpected error occurred'
        }
      } finally {
        this.isLoading = false
      }
    },
    
    clearInput() {
      this.inputNumbers = ''
      this.result = null
      this.error = null
    }
  }
}
</script>

<style scoped>
.string-calculator {
  min-height: 100vh;
  width: 100vw;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
  box-sizing: border-box;
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
}

.calculator-modal {
  width: 100%;
  max-width: 800px;
  display: flex;
  justify-content: center;
  align-items: center;
}

.modal-content {
  background: white;
  border-radius: 20px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.15);
  padding: 40px;
  width: 100%;
  max-width: 600px;
  position: relative;
  animation: slideIn 0.3s ease-out;
}

@keyframes slideIn {
  from {
    opacity: 0;
    transform: translateY(-20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.title {
  text-align: center;
  color: #333;
  margin-bottom: 30px;
  font-size: 2.5rem;
  font-weight: 700;
}

.input-section {
  margin-bottom: 25px;
}

.input-label {
  display: block;
  margin-bottom: 10px;
  color: #555;
  font-weight: 600;
  font-size: 1.1rem;
}

.numbers-input {
  width: 100%;
  padding: 15px;
  border: 2px solid #e1e5e9;
  border-radius: 10px;
  font-size: 1rem;
  font-family: 'Courier New', monospace;
  resize: vertical;
  transition: border-color 0.3s ease;
}

.numbers-input:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.button-section {
  display: flex;
  gap: 15px;
  margin-bottom: 25px;
  justify-content: center;
}

.calculate-btn, .clear-btn {
  padding: 12px 30px;
  border: none;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.calculate-btn {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.calculate-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
}

.calculate-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.clear-btn {
  background: #f8f9fa;
  color: #6c757d;
  border: 2px solid #e9ecef;
}

.clear-btn:hover {
  background: #e9ecef;
  transform: translateY(-2px);
}

.result-section {
  margin-bottom: 30px;
}

.result {
  padding: 15px;
  border-radius: 8px;
  font-size: 1.1rem;
  text-align: center;
}

.result.success {
  background: #d4edda;
  color: #155724;
  border: 1px solid #c3e6cb;
}

.result.error {
  background: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
}


@media (max-width: 768px) {
  .string-calculator {
    padding: 10px;
  }
  
  .modal-content {
    padding: 20px;
    margin: 10px;
    max-width: 100%;
  }
  
  .title {
    font-size: 2rem;
    margin-bottom: 20px;
  }
  
  .button-section {
    flex-direction: column;
    gap: 10px;
  }
  
  .calculate-btn, .clear-btn {
    width: 100%;
    padding: 15px;
  }
  
  
  .input-label {
    font-size: 1rem;
  }
  
  .numbers-input {
    font-size: 0.95rem;
  }
}

@media (max-width: 480px) {
  .string-calculator {
    padding: 5px;
  }
  
  .modal-content {
    padding: 15px;
    border-radius: 15px;
  }
  
  .title {
    font-size: 1.8rem;
    margin-bottom: 15px;
  }
  
  .input-section {
    margin-bottom: 20px;
  }
  
  .button-section {
    margin-bottom: 20px;
  }
  
}
</style>
