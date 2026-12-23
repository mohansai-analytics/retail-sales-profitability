# Measures

## Latest Revenue

```dax
Latest Revenue = VAR LastKey = MAX('Public'[Period]) RETURN CALCULATE(MAX('Public'[Revenue]), 'Public'[Period]=LastKey)
```

## Latest After-tax income

```dax
Latest After-tax income = VAR LastKey = MAX('Public'[Period]) RETURN CALCULATE(MAX('Public'[After-tax income]), 'Public'[Period]=LastKey)
```

## Net margin

```dax
Net margin = DIVIDE([Latest After-tax income],[Latest Revenue])
```

## Periods

```dax
Periods = DISTINCTCOUNT('Public'[Period])
```

## Case Gross INR

```dax
Case Gross INR = SUM('Company'[Gross INR])
```

## Case Discount INR

```dax
Case Discount INR = SUM('Company'[Discount INR])
```

## Case Returns INR

```dax
Case Returns INR = SUM('Company'[Returns INR])
```

## Case Net INR

```dax
Case Net INR = SUM('Company'[Net INR])
```

## Case Profit INR

```dax
Case Profit INR = SUM('Company'[Profit INR])
```

## Gross margin

```dax
Gross margin = DIVIDE([Case Profit INR],[Case Net INR])
```

