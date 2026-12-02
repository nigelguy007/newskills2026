# Llama-Factory - Advanced

**Pages:** 14

---

## GPT-OSS¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/best_practice/gpt-oss.html

**Contents:**
- GPT-OSS¶
- 3 Steps to LoRA Fine-tuning for GPT-OSS¶
  - 1. Install LLaMA-Factory and transformers¶
  - 2. Train GPT-OSS on a single GPU (requires VRAM > 44 GB, multi-GPU supported)¶
  - 3. Merge LoRA Weights¶
  - Chat with the Fine-tuned Model¶
  - Full Fine-tuning Script¶

Fine-tune the Model via Web UI:

---

## NPU Inference¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/npu_inference.html

**Contents:**
- NPU Inference¶
- Environment Installation¶
  - Version Requirements¶
  - Hardware Environment¶
  - Software Environment¶
  - vLLM-Ascend Installation¶
  - LLaMA-Factory Installation¶
- Inference Testing¶
  - Web UI¶
  - Performance Comparison¶

Python: >= 3.10, < 3.12

CANN >= 8.1.RC1, including toolkit, kernels and nnal.

Use the following command to install vLLM-Ascend.

Use the following command to install LLaMA-Factory.

Use the following command to launch the LLaMA-Factory web UI.

Select a model, switch to chat mode, change the inference engine to vLLM, and then click Load Model.

In terms of inference performance, the vLLM framework is more than twice as fast as Hugging Face inference.

---

## Trainers¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/trainers.html

**Contents:**
- Trainers¶
- Pre-training¶
- Post-training¶
  - Supervised Fine-Tuning¶
  - RLHF¶
    - Reward model¶
    - PPO¶
  - DPO¶
  - KTO¶

Large language models learn language representations, initialize model weights and learn probability distributions through unsupervised pre-training on a large general-purpose dataset. After pre-training, we expect the model to handle large and diverse datasets, so that it can then be fine-tuned with supervised learning to adapt to specific tasks.

For pre-training, set stage to pt and make sure the dataset you use follows the pre-training dataset format.

After pre-training, the model's parameters are initialized. The model can understand semantics and grammar and recognize contextual relationships, and performs well on general tasks. Although the zero-shot and few-shot abilities that emerge in the model let it complete specific tasks to some degree, prompting alone does not always give satisfactory results. We therefore need post-training to make the model perform well enough on specific tasks.

Supervised Fine-Tuning (SFT) is a method of training a pre-trained model on a small labeled dataset. Compared with pre-training a new model from scratch, supervised fine-tuning of an existing pre-trained model is faster and cheaper.

For supervised fine-tuning, set stage to sft. A sample supervised fine-tuning configuration is given below:

Because the data a language model learns from during supervised fine-tuning comes from the internet, the model may not follow user instructions well, and may even output illegal or violent content. We therefore need to align the model's behavior with user needs (alignment). With RLHF (Reinforcement Learning from Human Feedback), we can further fine-tune the model using human feedback so that it follows user instructions better and more safely.

However, collecting real human data is time-consuming and expensive. A natural idea is to train a reward model to evaluate the language model's outputs in place of humans. To train this reward model, we need it to learn human preferences, which is usually done by feeding it a preference dataset annotated by humans. Each example in a preference dataset has three parts: the input, a good response and a bad response. The reward model is trained on the preference dataset so that it evaluates the language model's outputs in a way that better matches human preferences.

When training a reward model, set stage to rm, make sure the dataset you use follows the preference dataset format, and specify the save path for the reward model. An example is given below:

After training the reward model, we can start the reinforcement learning part. Unlike supervised learning, reinforcement learning has no annotated data. The language model takes a prompt as input, and its output becomes the input to the reward model. The reward model evaluates the language model's output and returns that evaluation to the language model. Making sure both models run well is a challenging task. One way to do it is Proximal Policy Optimization (PPO). The main idea is that we want the language model's outputs to receive high ratings from the reward model, while not letting the language model change too "aggressively". This lets the model move toward human preferences without losing too much of its original problem-solving ability.

When using PPO for reinforcement learning, set stage to ppo and specify the path of the reward model to use. An example follows:

Since keeping both the language model and the reward model running well is challenging, one idea is to drop the reward model and train the language model directly on human preferences, which greatly simplifies the training process.

When using DPO, set stage to dpo, make sure the dataset you use follows the preference dataset format, and set the preference-optimization parameters. An example follows:

KTO (Kahneman-Tversky Optimization) was created to address the difficulty of obtaining paired preference data. KTO uses a new loss function that needs only binary labeled data, that is, you only have to label whether a response is good or bad to train, and it achieves results similar to or better than DPO.

When using KTO, set stage to kto, set the preference-optimization parameters and use a KTO dataset.

---

## Model Support¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/model_support.html

**Contents:**
- Model Support¶
- Registering a template¶
- Building Multimodal Data¶
- Providing the Model Path¶

LLaMA-Factory lets users add support for custom models. We will use the LLaMA-4 multimodal model as an example and walk through how to add support for a new model. For a multimodal model, there are two main tasks:

First, we can get the LLaMA-4 model's template with the following method

The output is shown below. From it we can read off the model's chat_template. You can also get the model's template from the Hugging Face repo.

From the output, we can see that LLaMA-4's chat_template consists mainly of the following parts:

User message: <|header_start|>user<|header_end|>\n\n{{content}}<|eot|>

Assistant message: <|header_start|>assistant<|header_end|>\n\n{{content}}<|eot|>

System message: <|header_start|>system<|header_end|>\n\n{{content}}<|eot|>

Tool message: <|header_start|>ipython<|header_end|>\n\n"{{content}}"<|eot|>

We can register a chat_template for a custom model with the register_template method in src/llamafactory/data/template.py. In practice, we usually append the assistant reply header <|header_start|>assistant<|header_end|> after the user's input to guide the model to respond. That is why the user-message and tool-output templates both carry the assistant reply header, and why the assistant message format format_assitant omits it and keeps only the content part {{content}}<|eot|>

From the output above we can fill in the name, format_user, format_assistant, format_system and format_observation fields.

The format_prefix field specifies the beginning of the model's input, and can usually be found in tokenizer_config.json.

The stop_words field specifies the model's stop words. Find eos_token_id in generation_config.json, then fill in the token corresponding to eos_token_id.

For multimodal models, we also need to specify the multimodal plugin in the mm_plugin field.

For multimodal models, we implement the parsing of multimodal data in LLaMA-Factory by following the original model.

We can implement a Llama4Plugin class in src/llamafactory/data/mm_plugin.py to parse multimodal data.

The Llama4Plugin class inherits from the BasePlugin class and implements the get_mm_inputs and process_messages methods to parse multimodal data.

get_mm_inputs converts multimodal data such as images and videos into inputs the model can accept, such as pixel_values. To implement get_mm_inputs, we first need to check whether llama4's processor is compatible with the existing implementation. The official model repo's processing_llama4.py shows that llama4's processor returns data containing the field pixel_values, which is compatible with the existing implementation in LLaMA-Factory. We therefore only need to follow the existing get_mm_inputs implementation.

process_messages inserts the appropriate number of placeholders into messages based on the size and number of the input images/videos, so that the model can parse the multimodal data correctly. We need to follow the original repo's implementation and LLaMA-Factory's conventions and return messages of type list[dict[str, str]].

Finally, provide the model's download path in src/llamafactory/extras/constants.py. For example:

**Examples:**

Example 1 (python):
```python
========== Template ==========
<|begin_of_text|><|header_start|>user<|header_end|>

{{content}}<|eot|><|header_start|>assistant<|header_end|>

{{content}}<|eot|><|header_start|>system<|header_end|>

{{content}}<|eot|><|header_start|>ipython<|header_end|>

"{{content}}"<|eot|><|header_start|>assistant<|header_end|>
```

Example 2 (python):
```python
register_template(
    # Template name
    name="llama4",
    # User message format, with the generation prompt appended at the end of the template
    format_user=StringFormatter(
        slots=["<|header_start|>user<|header_end|>\n\n{{content}}<|eot|><|header_start|>assistant<|header_end|>\n\n"]
    ),
    # Assistant message format
    format_assistant=StringFormatter(slots=["{{content}}<|eot|>"]),
    # System message format
    format_system=StringFormatter(slots=["<|header_start|>system<|header_end|>\n\n{{content}}<|eot|>"]),
    # Function call format
    format_function=FunctionFormatter(slots=["{{content}}<|eot|>"], tool_format="llama3"),
    # Tool output format, with the generation prompt appended at the end of the template
    format_observation=StringFormatter(
        slots=[
            "<|header_start|>ipython<|header_end|>\n\n{{content}}<|eot|><|header_start|>assistant<|header_end|>\n\n"
        ]
    ),
    # Tool call format
    format_tools=ToolFormatter(tool_format="llama3"),
    format_prefix=EmptyFormatter(slots=[{"bos_token"}]),
    stop_words=["<|eot|>", "<|eom|>"],
    mm_plugin=get_mm_plugin(name="llama4", image_token="<|image|>"),
)
```

---

## Quantization¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/quantization.html

**Contents:**
- Quantization¶
- PTQ¶
  - GPTQ¶
- QAT¶
  - AWQ¶
- AQLM¶
- OFTQ¶
  - bitsandbytes¶
  - HQQ¶
  - EETQ¶

As language models keep growing, it is widely recognized that they are hard and expensive to train. As the number of users grows, the cost of model inference also keeps climbing, and can even become the main factor limiting model deployment. We therefore need to compress models to speed up inference, and model quantization is one effective way to do that.

The parameters of large language models are usually stored as high-precision floating-point numbers, which means inference needs a lot of compute. Quantization converts parameters stored in a high-precision data type into a low-precision data type, which speeds up inference without changing the number of parameters or the architecture. This makes model deployment more economical, efficient and feasible.

A floating-point number generally has 3 parts: the sign bit, the exponent bits and the mantissa bits. The more exponent bits, the larger the range of numbers that can be represented. The more mantissa bits, the higher the precision.

Quantization can be divided by when it happens into post-training quantization and quantization-aware training, and by how the quantization parameters are determined into static quantization and dynamic quantization.

Post-Training Quantization (PTQ) generally means that after the model has been pre-trained, the quantization parameters are determined from a calibration dataset and the model is then quantized.

GPTQ (Group-wise Precision Tuning Quantization) is a static post-training quantization technique. "Static" means that once the pre-trained model is fixed, the quantization parameters no longer change after quantization. GPTQ quantizes an fp16 model to 4-bit, saving about 75% of GPU memory while greatly improving inference speed. To use a GPTQ-quantized model, specify the quantized model's name or path, for example model_name_or_path: TechxGenus/Meta-Llama-3-8B-Instruct-GPTQ

In Quantization-Aware Training (QAT), the model is generally quantized during pre-training and then fine-tuned again on training data to obtain the final quantized model.

AWQ (Activation-Aware Layer Quantization) is a static post-training quantization technique. Its idea is that a very small fraction of the weights are especially important, and to preserve performance these weights are not quantized. AWQ's advantage is that it needs a smaller calibration dataset and performs well on instruction-tuned and multimodal models. To use an AWQ-quantized model, specify the quantized model's name or path, for example model_name_or_path: TechxGenus/Meta-Llama-3-8B-Instruct-AWQ

AQLM (Additive Quantization of Language Models) is a PTQ method that quantizes only the model weights. It achieved the best performance at the time under 2-bit quantization, and also showed improved performance under 3-bit and 4-bit quantization. Although AQLM's gain in inference speed is not the most significant, its strong 2-bit results mean you can deploy large models with extremely low GPU memory usage.

OFTQ (On-the-fly Quantization) means that the model needs no calibration dataset and is quantized directly at inference time. OFTQ is a dynamic post-training quantization technique that preserves performance. When using the OFTQ quantization method, you therefore need to specify the pre-trained model, the quantization method quantization_method and the number of quantization bits quantization_bit. A configuration example using the bitsandbytes quantization method is given below:

Unlike GPTQ, bitsandbytes is a dynamic post-training quantization technique. bitsandbytes lets language models larger than 1B lose little performance after 8-bit quantization. A model quantized to 8-bit with bitsandbytes can save about 50% of GPU memory while maintaining performance.

Methods that depend on a calibration dataset tend to be more accurate, and methods that don't tend to be faster. HQQ (Half-Quadratic Quantization) aims to strike a good balance between accuracy and speed. As a dynamic post-training quantization method, HQQ needs no calibration stage, yet reaches accuracy comparable to methods that need a calibration dataset, with very fast inference.

EETQ (Easy and Efficient Quantization for Transformers) is a PTQ method that quantizes only the model weights. It is fast and easy to use.

---

## NPU Training¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/npu_training.html

**Contents:**
- NPU Training¶
- Supported Devices¶
- Single-Node Fine-tuning¶
- Multi-Node Fine-tuning¶

Atlas A2 training series (Atlas 800T A2, Atlas 900 A2 PoD, Atlas 200T A2 Box16, Atlas 300T A2)

Atlas 800I A2 inference series (Atlas 800I A2)

Taking a single davinci0 card as an example, download and use the Ascend LLaMA-Factory image.

First, run the following command in the current directory of your environment to enter the container.

When fine-tuning with multiple cards on a single machine, you can add NPU cards with --device /dev/davinci1, --device /dev/davinci2, and so on.

Ascend NPU cards are numbered from 0, and this is also true inside the docker container.

For example, if you map physical-machine NPU cards davinci6 and davinci7 into the container, their card numbers inside the container are 0 and 1.

After entering docker, install the dependencies, set the environment variables and configure the LoRA fine-tuning parameter file (qwen1_5_lora_sft_ds.yaml)

ASCEND_RT_VISIBLE_DEVICES=0 specifies the card number inside the container

USE_MODELSCOPE_HUB=1 uses ModelScope

In the LLAMA-Factory directory, create the following qwen1_5_lora_sft_ds.yaml:

Start LoRA fine-tuning with torchrun. If logs such as model loading and loss are output normally, fine-tuning has started successfully.

After LoRA fine-tuning, use llamafactory-cli chat to talk to the fine-tuned model interactively. Press Ctrl+C or type exit to leave the chat.

For multi-node fine-tuning, deploying with containers is not recommended (if a single machine is not enough, starting multiple containers makes resources even tighter). Install llamafactory directly on every node (see the installation steps in NPU), and you still need to install DeepSpeed and ModelScope:

After installation succeeds, explicitly specify the NPU cards you need on each node with export ASCEND_RT_VISIBLE_DEVICES=0,1,2,3. If not specified, all NPU cards on the current node are used by default.

Then, on each node you must specify the HCCL communication network interface of that node with export HCCL_SOCKET_IFNAME=eth0 (replace eth0 with the name of the target network interface).

In a two-machine setup, run the following two commands on the master node and the worker node (machine) respectively to start multi-node training:

---

## NPU¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/npu.html

**Contents:**
- NPU¶
- Install By Docker¶
  - Build and start the docker container with docker-compose¶
  - Without docker-compose¶
- Install By pip¶
  - Dependency 1: NPU driver¶
  - Dependency 2: NPU development package¶
  - Dependency 3: torch-npu¶
  - Dependency verification¶
- Verification¶

LLaMA-Factory currently supports Huawei Ascend 910b series chips (in 32GB and 64GB versions) through the torch-npu library. Compared with other setups, it requires 3 additional prerequisites

CANN Toolkit and Kernels libraries installed correctly

To make things easier for Ascend users, LLaMA-Factory offers two ways to set up: Install By Docker, which comes with the Ascend environment pre-installed, and Install By pip, where you install the Ascend environment yourself. Choose whichever suits you:

Make sure the host machine has the correct firmware and driver installed for your Ascend card model. See the Quick Installation of the Ascend Environment guide.

LLaMA-Factory offers two build methods, Build and start the docker container with docker-compose and Without docker-compose. Choose one according to your needs.

Enter the docker-npu directory of the LLaMA-Factory project, which holds the Dockerfile and docker-compose.yaml:

Build the docker image and start the docker container:

Build the docker image directly with docker build:

When installing with pip yourself, Python 3.10 is recommended. This version currently gives the most stable NPU experience, and other versions may run into unexpected issues.

You can follow the Quick Installation of the Ascend Environment guide, or complete the quick installation with the following commands:

For dependency 3, it is recommended to install it together with LLaMA-Factory as an optional extra, adding torch-npu to the install target. The command is as follows

After all 3 dependencies are installed, you can check whether torch_npu is available with the following python script

Use the following command to verify the LLaMA-Factory × Ascend installation:

As shown below, if the LLaMA-Factory, PyTorch NPU and CANN version numbers and the NPU model are displayed correctly, the installation succeeded.

Once the dependencies above are installed and verified, you can use the llamafactory-cli features as normal, like the rest of the documentation. NPU usage is non-intrusive. The main difference is that you need to change the device variable in the command line: replace the Nvidia card variable CUDA_VISIBLE_DEVICES with ASCEND_RT_VISIBLE_DEVICES, as in the command below

Specify the Ascend NPU cards through the ASCEND_RT_VISIBLE_DEVICES environment variable. For example, ASCEND_RT_VISIBLE_DEVICES=0,1,2,3 uses the four NPU cards 0, 1, 2 and 3 for fine-tuning/inference.

Ascend NPU cards are numbered from 0, and this is also true inside the docker container. For example, if you map NPU cards 6 and 7 of the physical machine into the container, their card numbers inside the container are 0 and 1.

Check whether torch-npu is installed. It is recommended to install LLaMA-Factory with pip install -e '.[torch-npu,metrics]'.

Q: Inference on Ascend NPU fails with RuntimeError: ACL stream synchronize failed, error code:507018

A: Set do_sample: false to disable random sampling.

https://github.com/hiyouga/LLaMA-Factory/issues/3840

Q: Fine-tuning/training a ChatGLM-series model fails with NotImplementedError: Unknown device for graph fuser

A: In the repo downloaded from ModelScope or Hugging Face, edit modeling_chatglm.py and uncomment the torch.jit decorators

https://github.com/hiyouga/LLaMA-Factory/issues/3788

https://github.com/hiyouga/LLaMA-Factory/issues/4228

Q: After fine-tuning/training starts, HCCL reports an error containing the following key information:

A: Kill all processes on the device side, wait 10s, and restart training.

https://github.com/hiyouga/LLaMA-Factory/issues/3839

Q: Inference with a TeleChat model on Ascend NPU fails with AssertionError: Torch not compiled with CUDA enabled

A: This problem is usually caused by hard-coded cuda references in the code. Following the error message, find where cuda is hard-coded and change it to the NPU equivalent. For example, replace .cuda() with .npu(), and .to("cuda") with .to("npu")

Q: Model fine-tuning fails with DeviceType must be NPU. Actual DeviceType is: cpu, for example the following error message

A: This kind of error is usually caused by some Tensors not being placed on the NPU. Make sure all operands of the operator named in the error are on the NPU. In the error above, the MulKernelNpuOpApi operator is a multiplication operator, so make sure both next_tokens and unfinished_sequences are on the NPU.

For more LLaMA-Factory × Ascend practice guides, see End-to-End Ascend Practice.

---

## Monitors¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/monitor.html

**Contents:**
- Monitors¶
- LlamaBoard¶
- SwanLab¶
- TensorBoard¶
- Wandb¶
- MLflow¶

LLaMA-Factory supports several training visualization tools, including LlamaBoard, SwanLab, TensorBoard, Wandb and MLflow.

LlamaBoard is the loss-curve dashboard built into the WebUI, which makes it easy to follow how the loss changes during training.

To use LlamaBoard, simply launch training from the WebUI.

SwanLab is an open-source training tracking and visualization tool. It works both in the cloud and offline, and supports hyperparameter logging, metric logging, multi-experiment comparison, hardware monitoring, experiment environment logging and more, which helps developers manage experiments effectively.

To use SwanLab, add the following parameters to the training configuration file when launching training:

Alternatively, enable SwanLab logging in the SwanLab module of the WebUI:

TensorBoard is TensorFlow's open-source offline training tracking tool, which can be used to log and visualize the training process.

To use TensorBoard, add the following parameters to the training configuration file when launching training:

Alternatively, enable TensorBoard logging under Enable External Logging Panel in the Other Settings module of the WebUI:

Wandb (Weights and Biases) is a cloud-based training tracking tool that can be used to log and visualize the training process.

To use Wandb, add the following parameters to the training configuration file when launching training:

Alternatively, enable Wandb logging under Enable External Logging Panel in the Other Settings module of the WebUI:

MLflow is an offline training tracking tool open-sourced by Databricks, used to log and visualize the training process.

To use MLflow, add the following parameters to the training configuration file when launching training:

Alternatively, enable MLflow logging under Enable External Logging Panel in the Other Settings module of the WebUI:

---

## Acceleration¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/acceleration.html

**Contents:**
- Acceleration¶
- FlashAttention¶
- Unsloth¶
- Liger Kernel¶

LLaMA-Factory supports several acceleration techniques, including FlashAttention, Unsloth and Liger Kernel.

FlashAttention speeds up attention computation while reducing memory usage.

To use FlashAttention, add the following parameters to the training configuration file when launching training:

The Unsloth framework supports large language models such as Llama, Mistral, Phi-3, Gemma, Yi, DeepSeek and Qwen, and supports 4-bit and 16-bit QLoRA/LoRA fine-tuning. It speeds up computation while also reducing GPU memory usage.

To use Unsloth, add the following parameters to the training configuration file when launching training:

Liger Kernel is a performance optimization framework for large language model training that effectively increases throughput and reduces memory usage.

To use Liger Kernel, add the following parameters to the training configuration file when launching training:

---

## Distributed Training¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/distributed.html

**Contents:**
- Distributed Training¶
- NativeDDP¶
  - Single Node, Multiple GPUs¶
    - llamafactory-cli¶
    - torchrun¶
    - accelerate¶
  - Multiple Nodes, Multiple GPUs¶
    - llamafactory-cli¶
    - torchrun¶
    - accelerate¶

LLaMA-Factory supports distributed training on a single node with multiple GPUs and on multiple nodes with multiple GPUs. It also supports three distributed engines: DDP, DeepSpeed and FSDP.

DDP (DistributedDataParallel) speeds up training through model parallelism and data parallelism. A program using DDP needs to spawn multiple processes and create a DDP instance for each process, and they synchronize with each other through the torch.distributed library.

DeepSpeed is a distributed training engine developed by Microsoft. It provides optimization techniques such as ZeRO (Zero Redundancy Optimizer), offload, Sparse Attention, 1-bit Adam and pipeline parallelism. You can choose among them according to your task requirements and devices.

FSDP uses Fully Sharded Data Parallel to handle more and larger models. In DDP, every GPU keeps a complete copy of the model parameters and optimizer parameters. FSDP instead shards the model parameters, gradients and optimizer parameters so that each GPU keeps only a part of them. Besides parallelism, FSDP can also offload model parameters to the CPU, further reducing GPU memory requirements.

NativeDDP is a distributed training method provided by PyTorch. You can start training with the following commands:

You can use llamafactory-cli to start the NativeDDP engine.

If CUDA_VISIBLE_DEVICES is not specified, all GPUs are used by default. To specify GPUs, for example GPUs 0 and 1, use:

You can also use the torchrun command to start the NativeDDP engine for single-node multi-GPU training. An example is given below:

You can also use the accelerate command to start single-node multi-GPU training.

First run the following command, and answer a series of questions according to your needs to generate a configuration file:

You can also use the torchrun command to start the NativeDDP engine for multi-node multi-GPU training.

You can also use the accelerate command to start multi-node multi-GPU training.

First run the following command, and answer a series of questions according to your needs to generate a configuration file:

DeepSpeed is an open-source deep learning optimization library developed by Microsoft, designed to improve the efficiency and speed of training large models. Before using DeepSpeed, you need to estimate the GPU memory required by your training task, and then choose a suitable ZeRO stage based on your task requirements and available resources.

ZeRO-1: shards only the optimizer states; each GPU holds a full copy of the model parameters and gradients.

ZeRO-2: shards the optimizer states and gradients; each GPU holds a full copy of the model parameters.

ZeRO-3: shards the optimizer states, gradients and model parameters.

In short: from ZeRO-1 to ZeRO-3, the higher the stage, the lower the GPU memory requirement, but the slower the training. In addition, setting offload_param=cpu greatly reduces the GPU memory requirement but also slows training down dramatically. So if you have enough GPU memory, use ZeRO-1 and make sure offload_param=none.

LLaMA-Factory provides example DeepSpeed configuration files for the different stages, including:

https://huggingface.co/docs/transformers/deepspeed provides a more detailed introduction.

You can use llamafactory-cli to start the DeepSpeed engine for single-node multi-GPU training.

To start the DeepSpeed engine, the deepspeed parameter in the configuration file specifies the path of the DeepSpeed configuration file:

You can also use the deepspeed command to start the DeepSpeed engine for single-node multi-GPU training.

When starting the DeepSpeed engine with the deepspeed command, you cannot use CUDA_VISIBLE_DEVICES to specify GPUs. Instead, use:

--include localhost:1 means only GPU 1 of this node is used.

LLaMA-Factory supports multi-node multi-GPU training with DeepSpeed. You can start it with the following command:

You can also use the deepspeed command to start multi-node multi-GPU training.

Each line of the hostfile specifies a node, in the format <hostname> slots=<num_slots>, where <hostname> is the node's hostname and <num_slots> is the number of GPUs on that node. Here is an example: .. code-block:

Learn more at https://www.deepspeed.ai/getting-started/.

If the hostfile variable is not specified, DeepSpeed searches for the /job/hostfile file. If it still isn't found, DeepSpeed uses all available GPUs on the local machine.

You can also use the accelerate command to start the DeepSpeed engine. First generate the DeepSpeed configuration file with the following command:

Simply modify the stage parameter in zero_optimization on top of ZeRO-0.

Simply add the offload_optimizer parameter in zero_optimization on top of ZeRO-0.

Simply modify the parameters in zero_optimization on top of ZeRO-0.

Simply add the offload_optimizer and offload_param parameters in zero_optimization on top of ZeRO-3.

https://www.deepspeed.ai/docs/config-json/ provides a more detailed introduction to the DeepSpeed configuration file.

PyTorch's Fully Sharded Data Parallel (FSDP) lets us handle more and larger models. LLaMA-Factory supports distributed training with the FSDP engine.

Different values of the FSDP parameter ShardingStrategy determine how the model is partitioned:

FULL_SHARD: shards the model parameters, gradients and optimizer states across GPUs, similar to ZeRO-3.

SHARD_GRAD_OP: shards the gradients and optimizer states across GPUs, while each GPU still keeps a full copy of the model parameters. Similar to ZeRO-2.

NO_SHARD: shards nothing. Similar to ZeRO-0.

You only need to modify examples/accelerate/fsdp_config.yaml and examples/extras/fsdp_qlora/llama3_lora_sft.yaml as needed, and then run the following command to start FSDP+QLoRA fine-tuning:

You can also start the FSDP engine with accelerate. The number of nodes and GPUs can be specified through num_machines and num_processes. Hugging Face provides a convenient configuration feature for this. Just run:

After answering a series of questions as prompted, we get the configuration file needed for FSDP.

Of course, you can also write fsdp_config.yaml yourself as needed.

Make sure num_processes matches the total number of GPUs actually used

Do not use GPTQ/AWQ models with FSDP+QLoRA

---

## Arguments¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/arguments.html

**Contents:**
- Arguments¶
- Finetuning Arguments¶
  - Basic Arguments¶
  - LoRA¶
  - RLHF¶
  - Freeze¶
  - Apollo¶
  - BAdam¶
  - GaLore¶
- Data Arguments¶

Whether to train the model in pure bf16 precision (without AMP).

Literal[“pt”, “sft”, “rm”, “ppo”, “dpo”, “kto”]

Literal[“lora”, “freeze”, “full”]

Whether to train only the parameters in the expanded blocks (LLaMA Pro mode).

freeze_multi_modal_projector

Whether to compute token-level accuracy during evaluation.

include_effective_tokens_per_second

Names of modules, other than the LoRA layers, to set as trainable and save in the final checkpoint. Use commas to separate multiple modules.

LoRA scaling factor. Generally lora_rank * 2.

The intrinsic rank r of LoRA fine-tuning. The larger r is, the more trainable parameters there are.

Names of modules to apply LoRA to. Use commas to separate multiple modules, and use all to specify all modules.

LoRA+ learning rate ratio (λ = ηB/ηA). ηA and ηB are the learning rates of adapter matrices A and B respectively.

loraplus_lr_embedding

Whether to use Rank-Stabilized LoRA.

Whether to use Weight-Decomposed LoRA.

Number of iteration steps FSVD performs in PiSSA. Use -1 to disable it.

Whether to convert the PiSSA adapter to a normal LoRA adapter.

Whether to create a new adapter with randomly initialized weights.

Coefficient of the sft loss in DPO training.

Literal[“sigmoid”, “hinge”, “ipo”, “kto_pair”, “orpo”, “simpo”]

Type of preference loss used in DPO training. Options: sigmoid, hinge, ipo, kto_pair, orpo, simpo.

Label smoothing coefficient, in the range [0, 0.5].

Weight of the chosen-label loss in KTO training.

Weight of the rejected-label loss in KTO training.

Reward margin in the SimPO loss.

Mini-batch size in PPO training.

Target KL value for adaptive KL control in PPO training.

Path of the reference model used in PPO or DPO training.

ref_model_quantization_bit

Number of quantization bits for the reference model; 4-bit or 8-bit quantization is supported.

reward_model_adapters

reward_model_quantization_bit

Literal[“lora”, “full”, “api”]

Type of reward model used in PPO training. Options: lora, full, api.

freeze_trainable_layers

Number of trainable layers. A positive number sets the last n layers as trainable; a negative number sets the first n layers as trainable.

freeze_trainable_modules

Names of trainable layers. Use all to specify all modules.

Names of modules, besides the hidden layers, that can be trained. The specified modules are set as trainable. Use commas to separate multiple modules.

Names of modules to apply APOLLO to. Use commas to separate multiple modules, and use all to specify all linear modules.

apollo_update_interval

Literal[“svd”, “random”]

APOLLO low-rank projection algorithm type (svd or random).

Literal[“std”, “right”, “left”]

Literal[“channel”, “tensor”]

APOLLO scaling type (channel or tensor).

BAdam usage mode. Options: layer or ratio.

Starting block index for layer-wise BAdam.

Block update strategy in layer-wise BAdam. Options: ascending, descending, random, fixed.

badam_switch_interval

Step interval between block updates in layer-wise BAdam. Use -1 to disable block updates.

Update ratio in ratio-wise BAdam.

Mask mode of the BAdam optimizer. Options: adjacent or scatter.

Verbosity level of the BAdam optimizer output: 0 means no output, 1 prints the block prefix, 2 prints the trainable parameters.

Names of modules to apply GaLore to. Use commas to separate multiple modules, and use all to specify all linear modules.

galore_update_interval

Type of GaLore projection. Options: std, reverse_std, right, left, full.

Names of the datasets used for training. Use commas to separate multiple datasets.

Names of the datasets used for evaluation. Use commas to separate multiple datasets.

Whether to compute the loss separately on each evaluation dataset. By default, the datasets are concatenated and the loss is computed overall.

Union[str, Dict[str, Any]]

Path of the folder where datasets are stored; can be a string or a dict. Type: str or dict (must follow the dataset_info.json format)

When a string, it is the path to the dataset directory, for example: data.

When a dict, it overrides the default behavior of loading from the local dataset_info.json. It should have the following structure:

Path of the folder where images, videos or audio are stored. If not specified, defaults to dataset_dir.

data_shared_file_system

In multi-node multi-GPU setups, whether the paths where the different machines store the dataset are on a shared file system. When this is true, dataset processing happens only on the first node; when false, it is done once on every node.

Maximum number of input tokens; anything longer is truncated.

Size of the buffer used to randomly select samples when streaming is enabled.

Literal[“concat”, “interleave_under”, “interleave_over”]

Dataset mixing strategy. Supports concat, interleave_under, interleave_over.

When using an interleave strategy, the probabilities of sampling from the multiple datasets. Separate the probabilities of multiple datasets with commas.

preprocessing_batch_size

preprocessing_num_workers

Maximum number of samples per dataset: when set, the number of samples in each dataset is truncated to the specified max_samples.

ignore_pad_token_for_loss

Whether to ignore pad tokens when computing the loss.

Size of the validation set relative to the training dataset used. Takes a value in [0, 1). When streaming is enabled, val_size should be an integer.

Whether to enable sequence packing. Enabled by default for pre-training.

Whether to enable sequence packing without cross-attention.

Path for saving or loading tokenized datasets. If the path exists, the existing tokenized datasets are loaded; if it doesn't exist, the tokenized datasets are saved to this path after tokenization.

Model path (local path or Hugging Face/ModelScope path).

Adapter path (local path or Hugging Face/ModelScope path). Use commas to separate multiple adapter paths.

Local path for saving models downloaded from Hugging Face or ModelScope.

Whether to use fast_tokenizer.

Whether to split special tokens during tokenization.

Special tokens to add to the tokenizer. Separate multiple special tokens with commas.

Optional[Literal[“linear”, “dynamic”, “yarn”, “llama3”]]

Scaling strategy for RoPE Embedding. Supports linear, dynamic, yarn or llama3.

Literal[“auto”, “disabled”, “sdpa”, “fa2”]

Whether to enable FlashAttention to speed up training and inference. Options: auto, disabled, sdpa, fa2.

Whether to enable Shift Short Attention (S^2-Attn).

Optional[Literal[“convert”, “load”]]

Specify convert when you need to convert the model to a mixture_of_depths (MoD) model; specify load when you need to load a mixture_of_depths (MoD) model.

Whether to use unsloth to optimize LoRA fine-tuning.

Coefficient of aux_loss in MoE architectures. The larger the value, the more balanced the load across experts.

disable_gradient_checkpointing

Whether to raise the precision of layernorm weights to fp32.

Whether to raise the precision of the lm_head output to fp32.

Literal[“huggingface”, “vllm”]

Backend engine used for inference. Supports huggingface or vllm.

Literal[“auto”, “float16”, “bfloat16”, “float32”]

Data type of the model weights and activations used for inference. Supports auto, float16, bfloat16, float32.

Authentication token used to log in to Hugging Face.

Authentication token used to log in to ModelScope Hub.

Authentication token used to log in to Modelers Hub.

Whether to trust code execution from datasets/models on the Hub.

Optional[torch.dtype]

Data type used to compute model outputs; no need to specify manually.

Optional[Union[str, Dict[str, Any]]]

Whether to disable CUDA graph in vLLM.

Optional[Union[dict, str]]

vLLM engine initialization configuration. Provided as a dict or JSON string.

Literal[“bitsandbytes”, “hqq”, “eetq”]

Specifies the algorithm used for quantization. Supports "bitsandbytes", "hqq" and "eetq".

Specifies the number of bits used during quantization, usually 4-bit, 8-bit, etc.

Literal[“fp4”, “nf4”]

Data type used for quantization. Supports "fp4" and "nf4".

Whether to use double quantization during quantization, usually for "bitsandbytes" int4 quantized training.

quantization_device_map

Optional[Literal[“auto”]]

Device map used for inference with 4-bit quantized models. Requires "bitsandbytes >= 0.43.0".

Literal[“cpu”, “auto”]

Device used when exporting the model; auto can speed up the export.

export_quantization_bit

export_quantization_dataset

Dataset path or dataset name used for quantizing the exported model.

export_quantization_nsamples

export_quantization_maxlen

True: save in .bin format. False: save in .safetensors format.

Name of the repo to upload the model to on Hugging Face.

Name of the evaluation task. Options: mmlu_test, ceval_validation, cmmlu_test

Path to save evaluation results. If the path already exists, an error is raised.

Download mode for the evaluation dataset: reuse the dataset if it already exists, otherwise download it.

DownloadMode.REUSE_DATASET_IF_EXISTS

Whether to use a sampling strategy to generate text. If set to False, greedy decoding is used.

Controls the randomness of the generated text. The higher the temperature, the more random the text; the lower the temperature, the more deterministic the text.

Parameter controlling the size of the candidate token set during generation. For example, top_p = 0.7 means the model first picks the highest-probability tokens until their cumulative probability exceeds 0.7, then samples from the set formed by those tokens.

Parameter controlling the size of the candidate token set during generation. For example, top_k = 50 means the model samples from the set of the 50 highest-probability tokens.

Beam width for beam_search. A value of 1 means beam_search is not used.

Maximum text length (including the length of both the input text and the generated text).

Maximum length of the generated text. Setting max_new_tokens overrides max_length.

Penalty coefficient for repeated tokens in generation. The generation probability of tokens that have already been generated is multiplied by 1/repetition_penalty. A value below 1.0 raises the probability of repeating tokens; a value above 1.0 lowers it.

Penalty coefficient for generated text length when using beam_search. length_penalty > 0 encourages the model to generate longer sequences, and length_penalty < 0 encourages shorter ones.

Default system_message, for example: "You are a helpful assistant."

Literal[“cloud”, “local”]

Training results are saved under <ray_storage_path>/ray_run_name.

Resources allocated to each worker process. Defaults to 1 GPU.

Literal[“SPREAD”, “PACK”, “STRICT_SPREAD”, “STRICT_PACK”]

Resource scheduling strategy for Ray training. Options: SPREAD, PACK, STRICT_SPREAD and STRICT_PACK.

DISABLE_VERSION_CHECK

LLAMAFACTORY_VERBOSITY

Sets the log level of LLaMA-Factory ("DEBUG", "INFO", "WARN")

Prefer ModelScope for downloading models/datasets, or use models/datasets from the cache path

Prefer Openmind for downloading models/datasets, or use models/datasets from the cache path

Whether to use Ray for distributed execution or task management.

Whether to enable specific PyTorch optimizations.

ASCEND_RT_VISIBLE_DEVICES

Network address of the master node in a Torchrun deployment

Port number the master node uses for communication in a Torchrun deployment

Rank of the current node among all nodes, usually from 0 to NNODES-1.

Sets the Gradio server IP address (for example 0.0.0.0)

Enables IPv6 support for the Gradio server

lmf can be used as shorthand for llamafactory-cli

---

## Adapters¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/adapters.html

**Contents:**
- Adapters¶
- Full Parameter Fine-tuning¶
- Freeze¶
- LoRA¶
  - LoRA+¶
  - rsLoRA¶
  - DoRA¶
  - PiSSA¶
- Galore¶
- BAdam¶

LLaMA-Factory supports several tuning algorithms, including Full Parameter Fine-tuning, Freeze, LoRA, Galore and BAdam.

Full-parameter fine-tuning means updating all the weights of the pre-trained model during training, but its GPU memory requirement is huge.

For full-parameter fine-tuning, set finetuning_type to full. Here is an example:

Freeze (frozen fine-tuning) means updating only a small portion of the model's weights during training, which lowers the GPU memory requirement.

For frozen fine-tuning, set finetuning_type to freeze and set the related parameters, such as the number of frozen layers freeze_trainable_layers and the names of trainable modules freeze_trainable_modules.

freeze_trainable_layers

Number of trainable layers. A positive number sets the last n layers as trainable; a negative number sets the first n layers as trainable. Default: 2

freeze_trainable_modules

Names of trainable layers. Use all to specify all modules. Default: all

freeze_extra_modules [optional]

Names of modules, besides the hidden layers, that can be trained. The specified modules are set as trainable. Use commas to separate multiple modules. Default: None

For LoRA fine-tuning, set finetuning_type to lora and set the related parameters. Here is an example:

additional_target [optional]

Names of modules, other than the LoRA layers, to set as trainable and save in the final checkpoint. Use commas to separate multiple modules. Default: None

LoRA scaling factor. Generally lora_rank * 2. Default: None

Dropout rate in LoRA fine-tuning. Default: 0

The intrinsic rank r of LoRA fine-tuning. The larger r is, the more trainable parameters there are. Default: 8

Names of modules to apply LoRA to. Use commas to separate multiple modules, and use all to specify all modules. Default: all

loraplus_lr_ratio [optional]

LoRA+ learning rate ratio (λ = ηB/ηA). ηA and ηB are the learning rates of adapter matrices A and B respectively. The ideal value for LoRA+ depends on the chosen model and task. Default: None

loraplus_lr_embedding [optional]

Learning rate of the LoRA+ embedding layer. Default: 1e-6

Whether to use Rank-Stabilized LoRA. Default: False.

Whether to use Weight-Decomposed LoRA. Default: False

Whether to initialize the PiSSA adapter. Default: False

Number of iteration steps FSVD performs in PiSSA. Use -1 to disable it. Default: 16

Whether to convert the PiSSA adapter to a normal LoRA adapter. Default: False

Whether to create a new adapter with randomly initialized weights. Default: False

In LoRA, adapter matrices A and B share the same learning rate. You can adjust the learning rate ratio by setting loraplus_lr_ratio. In LoRA+, the learning rate ηA of adapter matrix A is the optimizer learning rate, and the learning rate ηB of adapter matrix B is λ * ηA, where λ is the value of loraplus_lr_ratio.

LoRA fine-tunes by adding low-rank adapters, but increasing lora_rank often causes gradient collapse and makes training unstable. This makes it hard to get satisfactory results when fine-tuning with LoRA at a large lora_rank. rsLoRA (Rank-Stabilized LoRA) makes training more stable by modifying the scaling factor. To use rsLoRA, simply set use_rslora to True and set the lora_rank you want.

DoRA (Weight-Decomposed Low-Rank Adaptation) observes that although LoRA greatly reduces inference cost, there is still a gap between the performance it achieves and full fine-tuning.

DoRA decomposes the weight matrix into the product of a magnitude and a unit-direction matrix, and fine-tunes both (applying a LoRA decomposition to the direction matrix), striking a balance between LoRA and full fine-tuning.

To use DoRA, set use_dora to True.

In LoRA, adapter matrix A is initialized with kaiming_uniform, while adapter matrix B is initialized to all zeros. As a result, the initial input does not change the model output and the gradients are small, so convergence is slow. PiSSA initializes by directly decomposing the original weight matrix with singular value decomposition, and its advantage is that it converges faster and better.

To use PiSSA, set pissa_init to True.

When you want to use the GaLore (Gradient Low-Rank Projection) algorithm in training, you can configure it through the parameters in GaloreArguments.

Do not use LoRA together with GaLore/BAdam.

Do not set the ``gradient_accumulation`` parameter when ``galore_layerwise`` is ``true``.

Whether to use the GaLore algorithm. Default: False.

Names of modules to apply GaLore to. Use commas to separate multiple modules, and use all to specify all linear modules. Default: all.

galore_update_interval

Step interval between updates of the GaLore projection. Default: 200.

GaLore scaling factor. Default: 0.25.

Type of GaLore projection. Options: std, reverse_std, right, left, full. Default: std.

Whether to enable layer-wise updates to save more memory. Default: False.

BAdam is a memory-efficient full-parameter optimization method, and you can configure it in detail through the parameters in BAdamArgument. Here is an example:

Do not use LoRA together with GaLore/BAdam.

When using BAdam, set finetuning_type to full and pure_bf16 to True.

When badam_mode = layer, only single-GPU or multi-GPU training with DeepSpeed ZeRO3 is supported.

When badam_mode = ratio, only single-GPU training is supported.

Whether to use the BAdam optimizer. Default: False.

BAdam usage mode. Options: layer or ratio. Default: layer.

Starting block index for layer-wise BAdam. Default: None.

Block update strategy in layer-wise BAdam. Options: ascending, descending, random, fixed. Default: ascending.

badam_switch_interval

Step interval between block updates in layer-wise BAdam. Use -1 to disable block updates. Default: 50.

Update ratio in ratio-wise BAdam. Default: 0.05.

Mask mode of the BAdam optimizer. Options: adjacent or scatter. Default: adjacent.

Verbosity level of the BAdam optimizer output: 0 means no output, 1 prints the block prefix, 2 prints the trainable parameters. Default: 0.

---

## Extras¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/extras.html

**Contents:**
- Extras¶
- LLaMA Pro¶

To address the forgetting problem of large language models, LLaMA Pro adds new modules to the original model to adapt it to new tasks, so that it outperforms the original model on multiple new tasks. LLaMA-Factory supports using LLaMA Pro. You can run expand.sh to expand Meta-Llama-3-8B-Instruct into llama3-8b-instruct-pro.

When training a LLaMA Pro model, you need to set use_llama_pro to true.

---

## Fine-tuning Best Practices¶

**URL:** https://llamafactory.readthedocs.io/en/latest/advanced/best_practice/index.html

**Contents:**
- Fine-tuning Best Practices¶

---
