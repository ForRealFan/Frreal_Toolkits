# MTI 448 Encyclopedia Term Refiner / 汉语百科448词条清洗 Skill

## Overview / 简介
A structured prompt engineering skill designed to generate and refine standard exam answers for the Chinese MTI (Master of Translation and Interpreting) 448 Encyclopedia exam. Based on an empirical analysis of 90 official reference entries across 11 categories.

专为考研翻译硕士（MTI）《汉语百科与写作（448）》科目设计的提示词技能模块。基于官方备考语料（11大类共90条真题样本）提炼的语言风格与作答骨架，用于将通用大模型生成的“科普风”草稿重构为高密度、符合阅卷踩分标准的“考场背诵版”答案。

## Structure / 目录结构
- `skill_prompt.md`: The core system prompt containing global constraints, negative rules, 11 category-specific routing formulas, and few-shot examples. (包含全局约束、避坑红线、11类专属作答公式与范例的核心提示词)