import pandas as pd

# Data extracted from the JSON
data = [
    {
        "name": "Gender",
        "type": "single_choice_radio",
        "text": "Jste",
        "values": ["Muž", "Žena"]
    },
    {
        "name": "City_size",
        "type": "single_choice_radio",
        "text": "Jaký je počet obyvatel v místě vašeho bydliště?",
        "values": ["Méně než 2 000 obyvatel", "2 000 - 10 000 obyvatel", "10 001 - 50 000 obyvatel", "50 001 - 100 000 obyvatel", "více než 100 000 obyvatel"]
    },
    {
        "name": "Income",
        "type": "single_choice_radio",
        "text": "Jaký je čistý měsíční příjem Vaší rodiny (domácnosti)?",
        "values": ["do 20.000", "21 000 - 30.000 Kč", "31.000 - 40.000", "41.000 - 50.000", "51.000 - 60.000", "61.000 - 70.000", "71.000 - 80.000", "81.000 - 90.000", "91.000 - 100.000", "101.000 a více"]
    },
    {
        "name": "Country",
        "type": "single_choice_radio",
        "text": "Z jaké jste země pocházíte?",
        "values": ["Česká republika", "Slovensko", "Ukrajina", "USA", "Spojené království", "Německo", "Rakousko", "Polsko", "Jiná země"]
    },
    {
        "name": "Household",
        "type": "numerical_value",
        "text": "Kolik osob žije ve Vaší domácnosti včetně Vás? Uvažujte prosím pouze ty, které zde trvale žijí.",
        "values": ["1-100"] # As this is a range, representing it as a single string
    },
    {
        "name": "Household_less_than_18",
        "type": "numerical_value",
        "text": "Kolik z nich je mladších 18 let?",
        "values": ["0-100"] # Representing the range as a single string
    },
    {
        "name": "Age",
        "type": "numerical_value",
        "text": "Kolik je vám let?",
        "values": ["1-110"] # Age range represented as a single string
    },
    {
        "name": "Education",
        "type": "single_choice_radio",
        "text": "Nejvyšší dosažené vzdělání",
        "values": ["základní/á", "vyučen nebo SŠ bez maturity", "maturita", "vyšší odborná škola", "vysokoškolské bakalářské (Bc.)", "vysokoškolské magisterské (Mgr., Ing.)", "vysokoškolské doktorské (Dr.)", "Jiné"]
    }
]

# Convert the data into a pandas DataFrame
df = pd.DataFrame(data)
# Expand the 'values' column into a string of comma-separated values for better readability
df['values'] = df['values'].apply(lambda x: ', '.join(x))

df
