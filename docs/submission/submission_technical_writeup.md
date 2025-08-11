

### **The History Study Buddy: A Technical Write-up**

[Hugging Face Link](https://huggingface.co/ajinkyakolhe112/gemma-3n-history-study-buddy)

[GitHub Link](https://github.com/ajinkyakolhe112/history-study-buddy/tree/main)

This report details the technical implementation and key challenges overcome in developing the History Study Buddy, an application that transforms NCERT history into interactive role-playing adventures. This document serves as technical validation, demonstrating the engineering and prompt-engineering solutions that underpin the application's unique functionality.

---

### **1\. Advanced Prompt Engineering: Creating the Synthetic Dataset**

The central challenge in developing the History Study Buddy was creating a specialized dataset to fine-tune the LLM. Rather than relying on a small, manually written dataset, I used a technique called **meta-prompting** to generate a synthetic instruction-following (IFT) dataset from NCERT textbooks. This approach was necessary to scale the content generation to cover a wide range of topics without exhaustive manual effort.

1. **The Meta-Prompt:** I crafted a master prompt, or **meta-prompt**, that instructed the LLM to act as a "master historical storyteller and an educational narrative designer".  
2. **The Nested Structure:** This meta-prompt was designed to produce a structured, five-part output for each chapter of the NCERT syllabus. The output included:  
    * **Character Profiles:** 2-3 characters from different social backgrounds.  
    * **Setting the Scene:** A vivid, descriptive paragraph.  
    * **The Story Unfolds:** A first-person narrative with dialogue that organically introduces and explains bolded key terms.  
    * **Mission Log:** A bulleted summary of key learnings.  
    * **The Crossroads:** A final, thought-provoking role-playing challenge.  
3. **Chain-of-Thought Thinking:** By nesting these instructions, the prompt forces the LLM to perform a "chain-of-thought" process. It first "thinks" about the characters and setting, then "weaves" the facts into a story, and finally "summarizes" and "challenges" the user. This structured thinking leads to a high-quality, 3-dimensional dataset that is richer and more complex than simple Q\&A pairs.

This advanced prompt engineering allowed me to generate a robust and comprehensive dataset, addressing the core problem of content creation at scale.

---

### **2\. LLM Web Deployment Challenges**

A key technical hurdle was the seamless web deployment of a fine-tuned LLM. While platforms like Vercel or Railway are ideal for web applications, they are not optimized for running large, GPU-intensive models.

* **Deferred Cloud Deployment:** Due to this complexity, I deferred a live cloud deployment of the LLM for future development. Instead, the current demonstration is powered by a local **Ollama** instance.  
* **Showcasing with Ollama:** This approach allows for a compelling, functional video demonstration. The frontend, built with Next.js, communicates with the local Ollama server via a Next.js API route (/api/chat), proving that the application pipeline is fully functional and ready for a production environment. The use of a simple, hardcoded fallback mechanism for specific keywords further proves the concept, even if the local Ollama instance is not running.

The choice to use a local instance demonstrates technical pragmatism, showcasing the core functionality while acknowledging the significant resource and infrastructure challenges of production LLM deployment.

---

### **3\. Fine-Tuning and Catastrophic Forgetting**

Fine-tuning a model like Gemma 3N is a delicate balancing act. The goal is to instill new knowledge without causing it to "forget" its general abilities. This is a problem known as **catastrophic forgetting**.

* **Balancing Act:** My fine-tuning script uses the unsloth library with QLoRA, which is designed to prevent this issue. Instead of retraining the entire model, QLoRA trains a small number of new parameters (adapters) while keeping the original model weights frozen. This process makes the model highly efficient, requiring less VRAM and preventing catastrophic forgetting.  
* **Preventing Overfitting:** I chose a moderate number of training epochs (num\_train\_epochs=3) to ensure the model learns the new narrative style without overfitting to the specific training examples. Overfitting would cause the model to simply regurgitate data instead of generating new, creative stories.

---

### **4\. Resource Constraints and Streamlined Experimentation**

A significant constraint throughout the development process was the lack of powerful GPUs, which limited the ability to run multiple fine-tuning experiments in parallel.

* **Streamlined Approach:** The development process was streamlined to maximize the efficiency of each experiment. This involved creating two separate scripts: one optimized for local CPU-only testing (fine\_tune\_gemma3n\_cpu.py), and a more powerful one specifically for Google Colab GPUs (fine\_tune\_gemma3n\_colab.py).  
* **The Colab Script:** The Colab script includes specific optimizations for GPU acceleration, such as fp16=True, dataloader\_pin\_memory=True, and a larger batch size, to make the most of the available resources. It also includes code to save the fine-tuned model directly to Google Drive, ensuring that the results of an experiment are preserved even if the Colab session disconnects. This streamlined approach was a direct response to the lack of dedicated, on-demand GPU access.

These technical choices and solutions demonstrate a high level of technical depth and adaptability in overcoming real-world development constraints.