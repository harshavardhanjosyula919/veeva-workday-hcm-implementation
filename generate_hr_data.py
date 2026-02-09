"""
Veeva Systems - Workday HCM Business Systems Implementation
Global HR Data Generator for Employee Lifecycle Management
"""

import pandas as pd
import numpy as np
import random
from datetime import datetime, timedelta

np.random.seed(42)
random.seed(42)

def generate_global_workforce_data():
    """Generate synthetic global HR data mimicking Workday HCM structure"""
    print("Generating Veeva global workforce data...")
    
    n_employees = 3000
    
    # Veeva's global locations (per job description)
    countries = {
        'USA': {'regions': ['California', 'Massachusetts', 'North Carolina', 'Remote'], 'weight': 50},
        'UK': {'regions': ['England', 'Scotland'], 'weight': 15},
        'Germany': {'regions': ['Berlin', 'Munich', 'Hamburg'], 'weight': 12},
        'France': {'regions': ['Paris', 'Lyon'], 'weight': 8},
        'Japan': {'regions': ['Tokyo', 'Osaka'], 'weight': 10},
        'Singapore': {'regions': ['Singapore'], 'weight': 5}
    }
    
    departments = ['R&D', 'Sales', 'Customer Success', 'Engineering', 'Marketing', 
                   'Finance', 'Employee Success (HR)', 'Legal', 'Operations']
    
    employee_types = ['Full-Time', 'Part-Time', 'Contractor']
    
    # Workday Business Processes
    hire_dates = [datetime(2020, 1, 1) + timedelta(days=random.randint(0, 1500)) 
                  for _ in range(n_employees)]
    
    data = []
    for i in range(n_employees):
        emp_id = f"VEE_{10000 + i}"
        
        # Country/Region selection weighted by employee distribution
        country = random.choices(list(countries.keys()), 
                                weights=[v['weight'] for v in countries.values()])[0]
        region = random.choice(countries[country]['regions'])
        
        dept = random.choice(departments)
        emp_type = random.choices(employee_types, weights=[85, 10, 5])[0]
        
        # Hire and termination data (mimicking Workday transactions)
        hire_date = hire_dates[i]
        
        # 10% termination rate
        is_terminated = random.random() < 0.10
        term_date = None
        term_reason = None
        if is_terminated:
            term_date = hire_date + timedelta(days=random.randint(180, 1095))
            term_reason = random.choice(['Voluntary', 'Involuntary', 'Contract End'])
        
        # Workday HCM fields
        status = 'Active' if not is_terminated else 'Terminated'
        
        # Compensation (USD equivalent)
        base_salary = random.randint(50000, 180000)
        if dept in ['Engineering', 'R&D']:
            base_salary += random.randint(20000, 50000)
        
        # Benefits enrollment (US only for simplicity)
        benefits_enrolled = False
        if country == 'USA' and status == 'Active':
            benefits_enrolled = random.random() < 0.95
        
        # Absence management (PTO/vacation tracking)
        pto_balance = random.randint(0, 240) if status == 'Active' else 0
        
        # Performance review cycle
        last_review_date = hire_date + timedelta(days=365) if not is_terminated else None
        perf_rating = random.choice(['Exceeds', 'Meets', 'Partially Meets', 'N/A']) if not is_terminated else 'N/A'
        
        data.append({
            'Employee_ID': emp_id,
            'Country': country,
            'Region': region,
            'Department': dept,
            'Employee_Type': emp_type,
            'Hire_Date': hire_date.strftime('%Y-%m-%d'),
            'Status': status,
            'Termination_Date': term_date.strftime('%Y-%m-%d') if term_date else None,
            'Termination_Reason': term_reason,
            'Base_Salary': base_salary,
            'Benefits_Enrolled': benefits_enrolled,
            'PTO_Balance_Hours': pto_balance,
            'Last_Performance_Review': last_review_date.strftime('%Y-%m-%d') if last_review_date else None,
            'Performance_Rating': perf_rating,
            'Manager_ID': f"VEE_{10000 + random.randint(0, 200)}",  # Hierarchy
            'Cost_Center': f"CC_{random.randint(1000, 9999)}"
        })
    
    df = pd.DataFrame(data)
    df.to_csv('data/global_workforce_data.csv', index=False)
    
    print(f"✓ Generated {len(df)} global employee records")
    print(f"✓ Active Employees: {len(df[df['Status']=='Active'])}")
    print(f"✓ Countries: {df['Country'].nunique()}")
    print(f"✓ Departments: {df['Department'].nunique()}")
    
    return df

if __name__ == "__main__":
    generate_global_workforce_data()
