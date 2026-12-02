# Llama-Factory - Getting Started

**Pages:** 7

---

## Installation¶

**URL:** https://llamafactory.readthedocs.io/en/latest/getting_started/installation.html

**Contents:**
- Installation¶
- Linux¶
  - CUDA Installation¶
- Windows¶
  - CUDA Installation¶
- LLaMA-Factory Installation¶
- LLaMA-Factory Verification¶
- LLaMA-Factory Advanced Options¶
  - Windows¶
    - QLoRA¶

CUDA is a parallel computing platform and programming model created by NVIDIA that lets developers use NVIDIA GPUs for high-performance parallel computing.

First, check whether your GPU supports CUDA at https://developer.nvidia.com/cuda-gpus

Make sure your current Linux version supports CUDA. Enter `uname -m && cat /etc/*release` on the command line; you should see output similar to the following

Check whether gcc is installed. Enter `gcc --version` on the command line; you should see output similar to the following

Download the CUDA version you need from the following URL; version 12.2 is recommended here. https://developer.nvidia.com/cuda-gpus Note that you must choose the correct version based on the output above

If you have previously installed CUDA (for example version 12.1), you need to uninstall it first with `sudo /usr/local/cuda-12.1/bin/cuda-uninstaller`. If that command cannot run, you can directly:

After uninstalling, run the following commands and follow the prompts to continue the installation:

Note: Until you have confirmed that the driver bundled with CUDA is compatible with your GPU, it is recommended to deselect the Driver installation.

When finished, enter `nvcc -V` and check that the corresponding version number appears. If it does, the installation is complete.

Open Settings and find Windows specifications under About, and make sure your system version is in the following list:

Microsoft Windows 11 21H2

Microsoft Windows 11 22H2-SV2

Microsoft Windows 11 23H2

Microsoft Windows 10 21H2

Microsoft Windows 10 22H2

Microsoft Windows Server 2022

Open cmd and enter `nvcc -V`. If you see output similar to the following, the installation succeeded.

Otherwise, check your system environment variables and make sure CUDA has been added correctly.

Before installing LLaMA-Factory, make sure the following dependencies are installed:

Run the following commands to install LLaMA-Factory and its dependencies:

If environment conflicts occur, try `pip install --no-deps -e .` to resolve them

After installation, you can quickly verify that it succeeded by running `llamafactory-cli version`

If you see an interface similar to the one below, the installation was successful.

If you want to enable quantized LoRA (QLoRA) on Windows, choose the appropriate bitsandbytes release for your CUDA version.

If you want to enable FlashAttention-2 on Windows, choose the appropriate flash-attention release for your CUDA version.

PyTorch, an open-source deep learning framework widely used in machine learning and AI research.

Provides the packages needed to load Qwen v1 models.

ModelScope community, which offers downloads of pretrained models and datasets.

SwanLab, an open-source training tracking tool used to record and visualize the training process

Used for LLaMA Factory development and maintenance.

---

## WebUI¶

**URL:** https://llamafactory.readthedocs.io/en/latest/getting_started/webui.html

**Contents:**
- WebUI¶
- Training¶
- Evaluation, Prediction and Chat¶
- Export¶

LLaMA-Factory supports zero-code fine-tuning of large language models through the WebUI. After completing the [installation](installation), you can enter the WebUI with the following command:

The WebUI is divided into four main interfaces: Training, Evaluation & Prediction, Chat, and Export.

Then you can click the Start button to begin training the model.

About resuming from a checkpoint: adapter checkpoints are saved in the `output_dir` directory. Specify the Adapter Path to load a checkpoint and continue training.

If you need to use a custom dataset, add a description of the custom dataset to `data/data_info.json` and make sure the [dataset format](data_preparation) is correct; otherwise training may fail.

After training finishes, you can evaluate the model on a specified dataset in the Evaluation & Prediction interface by specifying the paths of the Model and Adapter.

You can also chat with the model in the Chat interface by specifying the Model, Adapter and Inference Engine and then typing your message to observe the results.

If you are satisfied with the model and want to export it, go to the Export interface, specify parameters such as Model, Adapter, Chunk Size, Export Quantization Level and Calibration Dataset, Export Device and Export Directory, and then click the Export button to export the model.

---

## Merge¶

**URL:** https://llamafactory.readthedocs.io/en/latest/getting_started/merge_lora.html

**Contents:**
- Merge¶
- Merging¶
- Quantization¶

After training a LoRA adapter on top of a pretrained model, we do not want to load the pretrained model and the LoRA adapter separately for every inference, so we need to merge the pretrained model and the LoRA adapter into a single model and export it, optionally with quantization. Depending on whether quantization is used and which quantization algorithm is chosen, the exported configuration files differ.

You can merge models with the command `llamafactory-cli export merge_config.yaml`. The `merge_config.yaml` must be configured according to your situation.

`examples/merge_lora/llama3_lora_sft.yaml` provides an example configuration for merging.

The model `model_name_or_path` must exist and correspond to the `template`. `adapter_name_or_path` must correspond to the adapter output path `output_dir` used during fine-tuning.

When merging a LoRA adapter, do not use a quantized model or specify a quantization bit width. You can merge using a local or downloaded unquantized pretrained model.

After merging the model and obtaining the full model, to optimize deployment, people usually compress the model with quantization techniques based on factors such as GPU memory usage, running cost and inference speed, in order to deploy more efficiently.

Quantization effectively reduces memory usage and speeds up inference by compressing data precision. LLaMA-Factory supports several quantization methods, including:

Post-training quantization methods such as GPTQ (Post Training Quantization) quantize a pretrained model after training. We use quantization to convert a pretrained model represented in high precision into a low-precision model, reducing memory usage and speeding up inference without losing too much model performance. We want the low-precision data type to approximate the high-precision data type as closely as possible within its limited representable range, so we need to specify the quantization bit width `export_quantization_bit` and the calibration dataset `export_quantization_dataset`.

model_name_or_path: name or path of the pretrained model

export_quantization_bit: quantization bit width

export_quantization_dataset: quantization calibration dataset

export_size: maximum size of the exported model file

export_legacy_format: whether to export in the legacy format

QLoRA is a technique that trains with the LoRA method on top of a 4-bit quantized model. It greatly reduces memory usage and inference time while largely preserving model performance.

Do not use a quantized model or set the quantization bit width `quantization_bit`

---

## Inference¶

**URL:** https://llamafactory.readthedocs.io/en/latest/getting_started/inference.html

**Contents:**
- Inference¶
- Inference Configuration for the Original Model¶
- Inference Configuration for a Fine-tuned Model¶
- Multimodal Models¶
- Batch Inference¶
  - Dataset¶
  - api¶

LLaMA-Factory supports several ways of running inference.

You can use `llamafactory-cli chat inference_config.yaml` or `llamafactory-cli webchat inference_config.yaml` to run inference and chat with the model. For chat, the configuration file only needs to specify the original model `model_name_or_path` and the `template`, plus `adapter_name_or_path` and `finetuning_type` if it is a fine-tuned model.

If you want to feed a large dataset to the model and save the inference results, you can start the vllm inference engine to run fast batch inference over a large dataset. You can also do batch inference through api calls by [deploying an api service](#api).

By default, model inference uses the Huggingface engine. You can also specify `infer_backend: vllm` to use the vllm inference engine for faster inference.

Whichever method you use for inference, the model `model_name_or_path` must exist and correspond to the `template`.

For inference with the original model, `inference_config.yaml` only needs to specify the original model `model_name_or_path` and the `template`.

For inference with a fine-tuned model, in addition to the original model and the template, you also need to specify the adapter path `adapter_name_or_path` and the fine-tuning type `finetuning_type`.

For multimodal models, you can run the following command to perform inference.

An example configuration for `examples/inference/llava1_5.yaml` is as follows:

You can start the vllm inference engine and run batch inference on a dataset with the following command:

If you need to use the api for batch inference, you only need to specify the model, adapter (optional), template, fine-tuning method and so on.

Below is an example of starting and calling the api service:

You can start the api service with `API_PORT=8000 CUDA_VISIBLE_DEVICES=0 llamafactory-cli api examples/inference/llama3_lora_sft.yaml` and call it by running the following example program:

---

## Eval¶

**URL:** https://llamafactory.readthedocs.io/en/latest/getting_started/eval.html

**Contents:**
- Eval¶
- General Capability Evaluation¶
- NLG Evaluation¶
- Evaluation-related Parameters¶

After training a model, you can evaluate its performance with `llamafactory-cli eval examples/train_lora/llama3_lora_eval.yaml`.

The example configuration file `examples/train_lora/llama3_lora_eval.yaml` is as follows:

In addition, you can obtain the model's BLEU and ROUGE scores to assess generation quality with `llamafactory-cli train examples/extras/nlg_eval/llama3_lora_predict.yaml`.

The example configuration file `examples/extras/nlg_eval/llama3_lora_predict.yaml` is as follows:

Likewise, you can also specify the model and dataset in the command `python scripts/vllm_infer.py --model_name_or_path path_to_merged_model --dataset alpaca_en_demo` to use the vllm inference framework for faster inference.

Name of the evaluation task; options are mmlu_test, ceval_validation, cmmlu_test

Path to the folder containing the evaluation dataset; default is evaluation.

Random seed for the data loader; default is 42.

Language used for evaluation; options are en and zh. Default is en.

Number of few-shot examples; default is 5.

Path where evaluation results are saved; default is None. An error is raised if the path already exists.

Download mode for the evaluation dataset; default is DownloadMode.REUSE_DATASET_IF_EXISTS. If the dataset already exists it is reused; otherwise it is downloaded.

---

## Data Preparation¶

**URL:** https://llamafactory.readthedocs.io/en/latest/getting_started/data_preparation.html

**Contents:**
- Data Preparation¶
- Alpaca¶
  - Instruction Supervised Fine-tuning Dataset¶
  - Pretraining Dataset¶
  - Preference Dataset¶
  - KTO Dataset¶
  - Multimodal Dataset¶
    - Image Dataset¶
    - Video Dataset¶
    - Audio Dataset¶

`dataset_info.json` contains all preprocessed local datasets and online datasets. If you want to use a custom dataset, you must add a definition of the dataset and its contents to the `dataset_info.json` file.

We currently support datasets in Alpaca format and ShareGPT format.

Instruction tuning optimizes the model's performance under specific instructions by having it learn detailed instructions and the corresponding answers.

The content in the `instruction` column is the human instruction, the content in the `input` column is the human input, and the content in the `output` column is the model answer. Here is an example

During instruction supervised fine-tuning, the content of the `instruction` column is concatenated with the content of the `input` column to form the final human input, i.e. the human input is `instruction\ninput`. The content of the `output` column is the model answer. In the example above, the final human input is:

If specified, the content of the `system` column is used as the system prompt.

The `history` column is a list of string pairs, representing the instruction and answer of each turn in the message history. Note that during instruction supervised fine-tuning, the answers in the message history are also used for model learning.

Below is an example of a multi-turn conversation in alpaca format; for a single-turn conversation, simply omit the `history` column.

For data in the format above, the dataset description in `dataset_info.json` should be:

Large language models are pretrained by learning from unlabeled text in order to learn language representations. Pretraining datasets are usually obtained from the internet, because the internet provides a large amount of text from many different domains, which helps improve the model's generalization ability. The text format of a pretraining dataset is described below:

During pretraining, only the content (i.e. the document) in the `text` column is used for model learning.

For data in the format above, the dataset description in `dataset_info.json` should be:

Preference datasets are used for reward model training, DPO training and ORPO training. For the system instruction and human input, a preference dataset gives one better answer and one worse answer.

Some research shows that having the model learn "what is better" can make it better match human needs. It can even allow a model with relatively few parameters to outperform a model with more parameters.

A preference dataset must provide the better answer in the `chosen` column and the worse answer in the `rejected` column. For a single round of Q&A, the format is as follows:

For data in the format above, the dataset description in `dataset_info.json` should be:

A KTO dataset is similar to a preference dataset, but instead of giving one better answer and one worse answer, a KTO dataset gives only a single true/false label for each round of Q&A. In addition to the final human input composed of `instruction` and `input` and the model answer `output`, a KTO dataset needs an extra `kto_tag` column (true/false) to indicate human feedback.

For data in the format above, the dataset description in `dataset_info.json` should be:

We currently support input from multimodal image datasets, video datasets and audio datasets.

A multimodal image dataset needs an extra `images` column containing the paths of the input images. Note that the number of images must strictly match the number of `<image>` tags in the text.

For data in the format above, the dataset description in `dataset_info.json` should be:

A multimodal video dataset needs an extra `videos` column containing the paths of the input videos. Note that the number of videos must strictly match the number of `<video>` tags in the text.

For data in the format above, the dataset description in `dataset_info.json` should be:

A multimodal audio dataset needs an extra `audio` column containing the paths of the input audio. Note that the number of audio files must strictly match the number of `<audio>` tags in the text.

For data in the format above, the dataset description in `dataset_info.json` should be:

The KTO dataset (example) and multimodal datasets (example) in ShareGPT format are similar to those in Alpaca format.

Pretraining datasets do not support the ShareGPT format.

Compared with datasets in alpaca format, the sharegpt format supports more role types, such as human, gpt, observation, function and so on. They form a list of objects presented in the `conversations` column. Here is an example in sharegpt format:

Note that human and observation must appear at odd positions, and gpt and function must appear at even positions.

For data in the format above, the dataset description in `dataset_info.json` should be:

A preference dataset in Sharegpt format likewise needs to provide the better message in the `chosen` column and the worse message in the `rejected` column. Here is an example:

For data in the format above, the dataset description in `dataset_info.json` should be:

The OpenAI format is just a special case of the sharegpt format, where the first message may be a system prompt.

For data in the format above, the dataset description in `dataset_info.json` should be:

---

## Supervised Fine-tuning¶

**URL:** https://llamafactory.readthedocs.io/en/latest/getting_started/sft.html

**Contents:**
- Supervised Fine-tuning¶
- Command Line¶

You can fine-tune with the parameters in `examples/train_lora/llama3_lora_sft.yaml` using the following command:

You can also override parameters in the yaml file by appending arguments:

LLaMA-Factory uses all visible compute devices by default. As needed, you can specify devices through `CUDA_VISIBLE_DEVICES` or `ASCEND_RT_VISIBLE_DEVICES`.

`examples/train_lora/llama3_lora_sft.yaml` provides an example configuration for fine-tuning. It specifies model parameters, fine-tuning method parameters, dataset parameters, evaluation parameters and so on. You need to configure it yourself according to your needs.

The model `model_name_or_path` and dataset `dataset` must exist and correspond to the `template`.

Training stage; options: rm (reward modeling), pt (pretrain), sft (Supervised Fine-Tuning), PPO, DPO, KTO, ORPO

Fine-tuning method. Options: freeze, lora, full

Target modules for the LoRA method; default is all.

Dataset template; make sure the dataset template corresponds to the model.

per_device_train_batch_size

gradient_accumulation_steps

Learning rate schedule; options include linear, cosine, polynomial, constant, etc.

---
