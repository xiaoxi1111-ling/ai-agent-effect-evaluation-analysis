# AI Agent Effect Evaluation Analysis

## Overview
This project evaluates the business impact of an AI customer service agent based on simulated service session data.

The goal is to assess whether AI improves service efficiency, identify which issue types are suitable for AI handling, and provide routing and optimization suggestions for AI-to-human collaboration.

## Tools
- MySQL
- Power BI

## Data Scope
This project uses a simulated customer service session dataset with:
- 12,000 service sessions
- AI / Human / AI_to_Human handling groups
- multiple issue types such as logistics, refund, payment, coupon, order inquiry, and product inquiry

## What I built
I designed an evaluation framework from four angles:
- efficiency
- resolution effectiveness
- user experience
- transfer chain performance

Then I built summary tables for:
- overall handling group comparison
- issue-type level performance comparison
- AI routing strategy recommendations

## Key Results
- Built an evaluation dataset with **12,000 service sessions**
- Found that AI showed clear efficiency advantages in **order inquiry, coupon, and logistics** scenarios
- Identified **payment** and **refund** as issue types better suited for early transfer to human agents
- Found that the **AI_to_Human** chain had longer handling time and lower satisfaction, making it the key optimization focus

## Main Insight
AI is effective in standardized and high-frequency issue scenarios, but complex and sensitive issues still require better routing logic and human support.

The most important improvement direction is not only AI capability itself, but also the transition quality between AI and human service.

## Dashboard Preview

### 1. AI Service Effect Overview
![AI Service Effect Overview](report/01_ai_service_overview.png)

### 2. Issue Type Analysis
![Issue Type Analysis](report/02_issue_type_analysis.png)

### 3. Routing Strategy and Actions
![Routing Strategy and Actions](report/03_routing_strategy_and_actions.png)

## Project Structure
- `dashboard/`: Power BI dashboard file
- `report/`: dashboard screenshots
- `sql/`: SQL scripts
- `data/`: simulated service session dataset
- `docs/`: supporting notes