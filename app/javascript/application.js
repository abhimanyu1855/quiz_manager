// Quiz Manager - Vanilla JavaScript

// Global question counter
let questionCounter = 0;

// Initialize on DOM load
document.addEventListener('DOMContentLoaded', function() {
  initializeQuestionCounter();
  initializeExistingOptions();
});

// Initialize question counter based on existing questions
function initializeQuestionCounter() {
  const existingQuestions = document.querySelectorAll('.question-block');
  questionCounter = existingQuestions.length;
}

// Initialize correct answer buttons for existing options
function initializeExistingOptions() {
  document.querySelectorAll('.question-block').forEach(function(block) {
    const correctAnswerField = block.querySelector('.correct-answer-hidden');
    if (correctAnswerField && correctAnswerField.value) {
      const correctValue = correctAnswerField.value;
      block.querySelectorAll('.option-input').forEach(function(input) {
        if (input.value === correctValue) {
          const btn = input.closest('.option-input-row').querySelector('.btn-correct');
          if (btn) btn.classList.add('active');
        }
      });
    }
  });
}

// Add a new question
function addQuestion() {
  const container = document.getElementById('questions-container');
  const template = document.getElementById('question-template');
  
  if (!template || !container) return;
  
  const content = template.innerHTML
    .replace(/QUESTION_INDEX/g, questionCounter)
    .replace(/QUESTION_NUMBER/g, questionCounter + 1);
  
  const div = document.createElement('div');
  div.innerHTML = content;
  container.appendChild(div.firstElementChild);
  
  questionCounter++;
}

// Remove a question
function removeQuestion(button) {
  const questionBlock = button.closest('.question-block');
  
  // If there's a destroy field, mark for destruction
  const destroyField = questionBlock.querySelector('.destroy-field');
  if (destroyField) {
    destroyField.value = 'true';
    questionBlock.style.display = 'none';
  } else {
    // New question, just remove from DOM
    questionBlock.remove();
  }
}

// Update question type (show/hide appropriate fields)
function updateQuestionType(select) {
  const questionBlock = select.closest('.question-block');
  const optionsContainer = questionBlock.querySelector('.options-container');
  const trueFalseContainer = questionBlock.querySelector('.true-false-container');
  const correctAnswerContainer = questionBlock.querySelector('.correct-answer-container');
  
  // Hide all containers first
  if (optionsContainer) optionsContainer.style.display = 'none';
  if (trueFalseContainer) trueFalseContainer.style.display = 'none';
  if (correctAnswerContainer) correctAnswerContainer.style.display = 'none';
  
  // Show the appropriate container
  switch (select.value) {
    case 'mcq':
      if (optionsContainer) {
        optionsContainer.style.display = 'block';
      } else {
        // Create options container for new questions
        createOptionsContainer(questionBlock, select);
      }
      break;
    case 'true_false':
      if (trueFalseContainer) {
        trueFalseContainer.style.display = 'block';
      } else {
        createTrueFalseContainer(questionBlock, select);
      }
      break;
    case 'text':
      if (correctAnswerContainer) {
        correctAnswerContainer.style.display = 'block';
      } else {
        createTextAnswerContainer(questionBlock, select);
      }
      break;
  }
}

// Create options container for MCQ
function createOptionsContainer(questionBlock, select) {
  const questionIndex = questionBlock.dataset.questionIndex;
  
  const container = document.createElement('div');
  container.className = 'options-container';
  container.dataset.type = 'mcq';
  container.innerHTML = `
    <label class="form-label">Options (click ✓ to mark correct answer)</label>
    <div class="options-list-input"></div>
    <button type="button" class="btn btn-sm btn-outline" onclick="addOption(this)">+ Add Option</button>
    <input type="hidden" name="quiz[questions_attributes][${questionIndex}][correct_answer]" class="correct-answer-hidden">
  `;
  
  select.closest('.form-group').after(container);
}

// Create True/False container
function createTrueFalseContainer(questionBlock, select) {
  const questionIndex = questionBlock.dataset.questionIndex;
  
  const container = document.createElement('div');
  container.className = 'true-false-container';
  container.innerHTML = `
    <label class="form-label">Correct Answer</label>
    <div class="radio-group">
      <label class="radio-label">
        <input type="radio" name="quiz[questions_attributes][${questionIndex}][correct_answer]" value="true" class="form-radio">
        True
      </label>
      <label class="radio-label">
        <input type="radio" name="quiz[questions_attributes][${questionIndex}][correct_answer]" value="false" class="form-radio">
        False
      </label>
    </div>
  `;
  
  select.closest('.form-group').after(container);
}

// Create text answer container
function createTextAnswerContainer(questionBlock, select) {
  const questionIndex = questionBlock.dataset.questionIndex;
  
  const container = document.createElement('div');
  container.className = 'correct-answer-container';
  container.innerHTML = `
    <label class="form-label">Correct Answer</label>
    <input type="text" name="quiz[questions_attributes][${questionIndex}][correct_answer]" class="form-input" placeholder="Enter the correct answer...">
  `;
  
  select.closest('.form-group').after(container);
}

// Add an option to MCQ
function addOption(button) {
  const optionsContainer = button.closest('.options-container');
  const optionsList = optionsContainer.querySelector('.options-list-input');
  const questionBlock = button.closest('.question-block');
  const questionIndex = questionBlock.dataset.questionIndex;
  const optionIndex = optionsList.children.length;
  
  const optionRow = document.createElement('div');
  optionRow.className = 'option-input-row';
  optionRow.innerHTML = `
    <input type="text" class="form-input option-input" name="quiz[questions_attributes][${questionIndex}][options_attributes][${optionIndex}][content]" placeholder="Option text...">
    <button type="button" class="btn btn-sm btn-correct" onclick="markCorrect(this)" title="Mark as correct">✓</button>
    <button type="button" class="btn btn-sm btn-danger" onclick="removeOption(this)">×</button>
  `;
  
  optionsList.appendChild(optionRow);
}

// Remove an option
function removeOption(button) {
  const optionRow = button.closest('.option-input-row');
  const hiddenInput = optionRow.querySelector('input[type="hidden"][name*="[id]"]');
  
  if (hiddenInput) {
    // Existing option - create destroy field
    const destroyInput = document.createElement('input');
    destroyInput.type = 'hidden';
    destroyInput.name = hiddenInput.name.replace('[id]', '[_destroy]');
    destroyInput.value = 'true';
    optionRow.appendChild(destroyInput);
    optionRow.style.display = 'none';
  } else {
    // New option - remove from DOM
    optionRow.remove();
  }
}

// Mark an option as correct
function markCorrect(button) {
  const questionBlock = button.closest('.question-block');
  const optionsContainer = button.closest('.options-container');
  const correctAnswerField = optionsContainer.querySelector('.correct-answer-hidden');
  const optionInput = button.closest('.option-input-row').querySelector('.option-input');
  
  // Remove active class from all buttons in this question
  optionsContainer.querySelectorAll('.btn-correct').forEach(btn => btn.classList.remove('active'));
  
  // Add active class to clicked button
  button.classList.add('active');
  
  // Update hidden field with correct answer
  if (correctAnswerField && optionInput) {
    correctAnswerField.value = optionInput.value;
    
    // Update on input change
    optionInput.addEventListener('input', function() {
      if (button.classList.contains('active')) {
        correctAnswerField.value = this.value;
      }
    });
  }
}

// Confirm before deleting
document.addEventListener('click', function(e) {
  if (e.target.matches('[data-confirm]')) {
    if (!confirm(e.target.dataset.confirm)) {
      e.preventDefault();
    }
  }
});

// Handle form submissions with PATCH/DELETE methods
document.addEventListener('click', function(e) {
  const link = e.target.closest('a[data-method]');
  if (link) {
    e.preventDefault();
    const method = link.dataset.method;
    const url = link.href;
    
    const form = document.createElement('form');
    form.method = 'POST';
    form.action = url;
    form.style.display = 'none';
    
    const methodInput = document.createElement('input');
    methodInput.type = 'hidden';
    methodInput.name = '_method';
    methodInput.value = method;
    form.appendChild(methodInput);
    
    const csrfToken = document.querySelector('meta[name="csrf-token"]');
    if (csrfToken) {
      const tokenInput = document.createElement('input');
      tokenInput.type = 'hidden';
      tokenInput.name = 'authenticity_token';
      tokenInput.value = csrfToken.content;
      form.appendChild(tokenInput);
    }
    
    document.body.appendChild(form);
    form.submit();
  }
});
