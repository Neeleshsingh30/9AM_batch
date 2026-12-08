## Table of Contents

| # | Module | Topics |
|---|---|---|
| 1 | [Excel Basics](#module-1-excel-basics) | Intro, Workbook, References, Paste Special, Tables, Filter/Sort, Validation, Named Range, Protection, Errors |
| 2 | [Formulas and Functions](#module-2-formulas-and-functions) | IF, AND/OR, COUNTIFS/SUMIFS, TEXT, VLOOKUP, INDEX-MATCH, XLOOKUP, INDIRECT, OFFSET, Date, Maths, FILTER |
| 3 | [Data Analysis](#module-3-data-analysis) | Conditional Formatting, What-If, Regression, ToolPak, Storytelling, Custom Format, Timestamp, High-Value Customers, Descriptive Analytics |
| 4 | [Pivoting and Visualization](#module-4-pivoting-and-visualization) | Pivot + Dashboard, Bar, Line, Pie |
| 5 | [Features and Case Study](#module-5-features-functions-and-case-study) | Compare Lists, Repeating Text, Abbreviations, Case Study, Report |
| - | [Formula Cheat Sheet](#formula-cheat-sheet) | Ek jagah saare formulas |
| - | [End-to-End Workflow](#end-to-end-analysis-workflow) | Raw data se final report tak |

## Syllabus Coverage (saare topics ek jagah)

| Module | Topic | Section |
|---|---|---|
| 1 | Introduction to Excel and its role in data analysis | 1.1 |
| 1 | Understanding workbooks, sheets, and navigating Excel | 1.2 |
| 1 | Relative and Absolute Cell References, formatting and data input | 1.3 |
| 1 | Paste Special | 1.4 |
| 1 | Excel Tables | 1.5 |
| 1 | Data Filters and Sorting | 1.6 |
| 1 | Data Validation Tips and Tricks | 1.7 |
| 1 | Named Ranges | 1.8 |
| 1 | Worksheet and Workbook Protection | 1.9 |
| 1 | Handle Formula Errors | 1.10 |
| 2 | IF Formula, Nesting IF Formulas | 2.1 |
| 2 | IF with AND, OR Formulas | 2.2 |
| 2 | COUNTIFS, SUMIFS, AVERAGEIFS | 2.3 |
| 2 | Excel TEXT Functions | 2.4 |
| 2 | VLOOKUP Function | 2.5 |
| 2 | INDEX and MATCH Functions | 2.6 |
| 2 | XLOOKUP, XMATCH Function | 2.7 |
| 2 | INDIRECT Function | 2.8 |
| 2 | OFFSET Function | 2.9 |
| 2 | Date and Time Functions | 2.10 |
| 2 | Maths Functions | 2.11 |
| 2 | Return Multiple Values or Outputs via FILTER Function | 2.12 |
| 3 | Conditional Formatting | 3.1 |
| 3 | What-If Analysis | 3.2 |
| 3 | Linear Regression | 3.3 |
| 3 | Data Analysis Feature | 3.4 |
| 3 | Data Storytelling Tips | 3.5 |
| 3 | Add Symbols or Arrows in Custom Formatting | 3.6 |
| 3 | Create Timestamp | 3.7 |
| 3 | Find High-Value Customers | 3.8 |
| 3 | Advanced Descriptive Analytics | 3.9 |
| 4 | Pivot Table with Dashboard | 4.1 |
| 4 | Creating Bar Charts | 4.2 |
| 4 | Creating Line Charts | 4.3 |
| 4 | Creating Pie Charts | 4.4 |
| 5 | Compare Multiple Lists and Extract Matching / Common Names | 5.1 |
| 5 | Find Most Occurring / Repeating Text using Excel Formulas | 5.2 |
| 5 | Create Abbreviations in Excel (TEXTJOIN, TEXTSPLIT, LEFT) | 5.3 |
| 5 | Analyzing Data: hypothetical case study | 5.4 |
| 5 | Building Reports: reports and insights from the case study data | 5.5 |

---

# Module 1: Excel Basics

## 1.1 Introduction to Excel aur Data Analysis mein uska role

### Simple idea
Excel ek **bada digital register** hai jisme data rows (aadi line) aur columns (khadi line) mein likha jaata hai, aur Excel us data par **calculation, sorting, chart** sab automatically kar deta hai.

### Data analysis mein kyun?
Data analysis ka matlab hai: *data dekho -> saaf karo -> sawaal pucho -> jawab nikalo -> dusron ko dikhao.* Excel yeh sab ek hi jagah par kar deta hai.

| Step | Kaam | Excel mein kaise |
|---|---|---|
| 1. Collect | Data lana | CSV / web / database se import |
| 2. Clean | Galtiyan theek karna | Remove Duplicates, TRIM, Find & Replace |
| 3. Analyze | Sawaal ke jawab | Formulas, Pivot Table |
| 4. Visualize | Chart banana | Bar / Line / Pie |
| 5. Report | Result share karna | Dashboard, PDF |

### Example
Ek dukaan ki 1 saal ki bikri (sales) ki list hai. Sawaal: *"Kaunsa mahina sabse achha raha?"* Excel mein Pivot Table se 10 second mein jawab mil jaata hai. Haath se ginte to ghante lagte.

---

## 1.2 Workbook, Worksheet aur Navigation

### Simple idea
Socho Excel ek **kitaab** hai:

| Excel term | Kitaab se tulna | Matlab |
|---|---|---|
| **Workbook** | Poori kitaab | Ek Excel file (`.xlsx`) |
| **Worksheet** | Kitaab ka ek page | File ke andar ek tab (Sheet1, Sheet2) |
| **Cell** | Page ka ek chhota dabba | Ek row + ek column ka milan, e.g. `B3` |
| **Range** | Kai dabbe saath mein | `A1:D10` (A1 se D10 tak) |
| **Row** | Aadi line | 1, 2, 3... |
| **Column** | Khadi line | A, B, C... |

### Example
`C5` ka matlab: **column C**, **row 5**. `A1:B3` ka matlab: 6 cells (A1, A2, A3, B1, B2, B3).

### Zaroori shortcuts

| Shortcut | Kaam |
|---|---|
| `Ctrl + Arrow` | Data ke end tak jump |
| `Ctrl + Shift + Arrow` | Data select karna |
| `Ctrl + Home` / `Ctrl + End` | A1 par / last cell par |
| `Ctrl + PgUp` / `PgDn` | Sheets ke beech switch |
| `F2` | Cell edit karna |
| `F4` | `$` lock lagana (agla topic) |
| `Ctrl + T` | Table banana |
| `Ctrl + Shift + L` | Filter on/off |
| `Alt + =` | Auto Sum |
| `Ctrl + Z` / `Ctrl + Y` | Undo / Redo |

### Sheet handle karne ke steps
1. Neeche `+` dabao, nayi sheet judegi.
2. Sheet tab par double-click karke naam badlo.
3. Tab par right-click karke Delete, Move or Copy, Tab Color chuno.

---

## 1.3 Relative aur Absolute Cell References (aur Data Input / Formatting)

### Simple idea
Formula copy karne par Excel cell ke address ko **khud shift** kar deta hai. Kabhi yeh sahi hai, kabhi chahiye ki address **fix** rahe. Fix karne ke liye `$` lagate hain.

| Type | Likha kaise | Copy karne par kya hota hai |
|---|---|---|
| **Relative** | `A1` | Row aur column dono badalte hain |
| **Absolute** | `$A$1` | Kuch nahi badalta (poora lock) |
| **Mixed** | `$A1` | Column lock, row badalti hai |
| **Mixed** | `A$1` | Row lock, column badalta hai |

### Kaise kaam karta hai
Agar `C2` mein `=A2*B2` hai aur tum use `C3` mein copy karo, Excel samajhta hai: *"ek row neeche gaya, to A2 se A3, B2 se B3"*, yaani `=A3*B3`. Yeh **relative** hai.

### Example: GST nikalna
GST rate (18%) cell `E1` mein hai. Price column `B` mein hai.

| | A (Item) | B (Price) | C (GST amount) |
|---|---|---|---|
| 2 | Pen | 100 | `=B2*$E$1` = 18 |
| 3 | Bag | 500 | `=B3*$E$1` = 90 |

Agar `$E$1` ki jagah sirf `E1` likhte, to C3 mein `E2` ban jaata (khali cell) aur answer galat aata.

### Steps
1. `C2` mein `=B2*E1` likho.
2. Cursor `E1` par rakho, **`F4`** dabao. `$E$1` ban jaayega.
3. `Enter` dabao.
4. Cell ke kone ka chhota **fill handle** neeche kheencho.

### Data input aur formatting basics
- Text **left** aur numbers **right** align hote hain (default).
- `Ctrl + 1` dabane par **Format Cells** khulta hai: Number, Currency, Percentage, Date, Text.
- **Date hamesha proper date format mein daalo** (`09-12-2026`), text jaisa nahi. Warna date formulas kaam nahi karenge.
- Fill handle se series banao: `Jan` drag karo to Feb, Mar... aa jaayega.

### Common galtiyan
- `$` bhool jaana: formula neeche galat jagah point karta hai.
- Numbers ko text bana dena (cell ke kone mein hara tikona dikhe to samjho number text ban gaya).

---

## 1.4 Paste Special

### Simple idea
Normal paste = **sab kuch** copy (value + formula + colour). Paste Special = **sirf wahi cheez** copy karo jo chahiye.

### Options

| Option | Kya paste hota hai | Kab use karein |
|---|---|---|
| **Values** | Sirf result (formula nahi) | Formula hatake fixed number chahiye |
| **Formulas** | Sirf formula | Dusri jagah same logic |
| **Formats** | Sirf look (colour, border) | Format copy karna |
| **Transpose** | Row ko column, column ko row | Data ko ghumana |
| **Multiply / Add** | Poori range par ek number ka operation | 10% price badhana |

Shortcut: **`Ctrl + Alt + V`**

### Example 1: Sabhi prices 10% badhao
1. Kisi khali cell mein `1.1` likho aur **Copy** karo.
2. Prices ki range select karo.
3. `Ctrl + Alt + V`, phir **Multiply**, OK.
4. Khali cell ka `1.1` delete kar do.

Pehle: 100, 200, 300. Baad mein: 110, 220, 330.

### Example 2: Transpose
Data `A1:A4` (vertical) ko `C1:F1` (horizontal) mein chahiye. Copy karo, `C1` par Paste Special, **Transpose** par tick.

### Common galti
Formula wale cells ko doosri sheet mein simple paste karne par reference toot sakta hai. Aise mein **Values** paste karo.

---

## 1.5 Excel Tables

### Simple idea
Normal data ko **Table** bana do to Excel use ek smart object ki tarah treat karta hai. Naya data jaise hi neeche likho, **table khud bada ho jaata hai** aur formulas/charts bhi update ho jaate hain.

### Fayde
- Auto filter aur sort buttons
- Banded rows (alternate colours)
- Naya row add karte hi formula auto-fill
- Readable formulas (`[@Qty]` jaise naam)

### Steps
1. Data ke andar kahin click karo.
2. `Ctrl + T`, **My table has headers** par tick, OK.
3. **Table Design** tab mein **Table Name** mein naam likho: `tblSales`.

### Example: Structured references

| Item | Qty | Price | Total |
|---|---|---|---|
| Pen | 5 | 10 | `=[@Qty]*[@Price]` = 50 |
| Book | 2 | 100 | `=[@Qty]*[@Price]` = 200 |

Pure column ka total: `=SUM(tblSales[Total])` = 250.

### Common galti
Table ke andar **blank rows/columns** mat chhodo, aur har column ka **unique header** hona zaroori hai.

---

## 1.6 Data Filters aur Sorting

### Simple idea
- **Filter** = sirf wahi rows dikhana jo shart (condition) puri karein. Baaki **chhup** jaati hain (delete nahi hoti).
- **Sort** = rows ko **kisi order mein** lagana (A se Z, chhota se bada).

### Steps: Filter
1. Header row mein click karo, phir `Ctrl + Shift + L`.
2. Column ke dropdown arrow par click karo.
3. Value tick/untick karo, ya **Text/Number/Date Filters** chuno.
4. Filter hatane ke liye: **Data, Clear**.

### Steps: Multi-level Sort
1. **Data, Sort**.
2. Level 1: `Region` (A to Z).
3. **Add Level**, Level 2: `Sales` (Largest to Smallest).
4. OK.

### Example
Data: 200 orders. Maanlo tumhe **"West region ke wo orders jinki sales 50,000 se zyada ho"** chahiye:
- Region filter mein sirf `West` tick karo.
- Sales mein Number Filters, **Greater Than**, `50000`.

### Formula wala tareeka (365)
```excel
=SORT(FILTER(A2:D100, B2:B100="West"), 4, -1)
```
(West ki rows, 4th column ke hisaab se bade se chhote.)

### Common galti
Sort karte waqt **sirf ek column select** kar liya, to baaki columns apni jagah rahe aur data **mix ho gaya**. Hamesha poore table/data ke andar click karke sort karo.

---

## 1.7 Data Validation (Tips and Tricks)

### Simple idea
Cell mein **kya likha ja sakta hai uske rules** set karna, taaki koi galat entry kar hi na paye. Jaise form mein "Gender" ke liye dropdown dena.

### Steps
Cell/range select karo, **Data, Data Validation**.

| Allow | Setting | Example use |
|---|---|---|
| Whole number | between 1 and 100 | Marks |
| Decimal | 0 ya zyada | Price |
| **List** | `Yes,No,Maybe` | Dropdown |
| Date | after 01-01-2026 | Order date |
| Text length | equal to 10 | Mobile number |
| Custom | formula | Neeche dekho |

### Example: Dropdown banana
1. `D2:D50` select karo.
2. Data Validation, Allow = **List**, Source: `Cash,UPI,Card`.
3. OK. Ab har cell mein dropdown arrow aayega.

### Tips and Tricks
- Dropdown **range se**: Source mein `=$H$2:$H$10` likho.
- **Duplicate rokna:** Custom mein `=COUNTIF($A:$A,A2)=1`
- **Input Message** tab: cell select hote hi hint dikhe ("10 digit number daalo").
- **Error Alert** tab: galat entry par apna message dikhao.
- Purane galat data ko pakadne ke liye: Data Validation dropdown mein **Circle Invalid Data**.

### Common galti
Validation sirf **type karne par** rokta hai. **Copy-paste** se galat data aa sakta hai.

---

## 1.8 Named Ranges

### Simple idea
Kisi range ko **naam** de do (jaise phone mein contact ka naam), taaki `B2:B200` ki jagah `Sales` likh sako.

### Steps
1. Range select karo (`B2:B200`).
2. Formula bar ke left wale **Name Box** mein `Sales` likho aur `Enter` dabao.
3. Dekhne/edit karne ke liye: **Formulas, Name Manager**.

### Example

| Bina naam ke | Naam ke saath |
|---|---|
| `=SUM(B2:B200)` | `=SUM(Sales)` |
| `=SUMIFS(B2:B200,A2:A200,"West")` | `=SUMIFS(Sales,Region,"West")` |

### Fayde
Formula padhna aasan, `$` lagane ki zaroorat nahi, dropdown source banane mein kaam aata hai.

### Rules
Naam mein **space nahi**, number se shuru nahi, cell address jaisa nahi (`A1` nahi chalega). Space ki jagah `_` lagao: `Total_Sales`.

---

## 1.9 Worksheet aur Workbook Protection

### Simple idea
File mein **taala (lock)** lagana, taaki koi galti se formula na mita de.

| Level | Kya rokta hai | Kahan se |
|---|---|---|
| **Cell lock** | Specific cells ki editing | Format Cells, Protection |
| **Protect Sheet** | Sheet mein edit | Review, Protect Sheet |
| **Protect Workbook** | Sheet add/delete/rename | Review, Protect Workbook |
| **File password** | File kholna hi | File, Info, Protect Workbook, Encrypt with Password |

### Kaise kaam karta hai
Default mein **saare cells "Locked"** hote hain, lekin lock tabhi kaam karta hai jab **sheet protect** ho. Isliye trick: pehle jo cells **editable** rakhne hain unhe **unlock** karo, phir sheet protect karo.

### Steps: Sirf input cells editable
1. `Ctrl + A`, phir `Ctrl + 1`, **Protection** mein **Locked** par tick (sab lock).
2. Jo cells user bharega unhe select karo, `Ctrl + 1`, **Locked** ka tick hata do (unlock).
3. **Review, Protect Sheet**, password daalo, OK.

### Zaroori
Password **bhool gaye to wapas aana bahut mushkil** hai. Password kahin safe likh lo.

---

## 1.10 Formula Errors Handle karna

### Simple idea
Jab Excel formula ka answer nahi nikaal pata, wo **error** dikhata hai (`#` se shuru). Har error ka ek matlab hota hai.

| Error | Matlab | Aam wajah | Fix |
|---|---|---|---|
| `#DIV/0!` | Zero se divide | Denominator 0 ya khali | `=IFERROR(A2/B2,0)` |
| `#N/A` | Value nahi mili | Lookup mein match nahi | `=IFNA(VLOOKUP(...),"Nahi mila")` |
| `#VALUE!` | Galat type | Text + number | Data type check karo |
| `#REF!` | Reference toota | Referenced cell delete hua | Reference theek karo |
| `#NAME?` | Naam samajh nahi aaya | Function ki spelling galat | Spelling dekho |
| `#NUM!` | Galat number | Bahut bada/invalid number | Input check karo |
| `#SPILL!` | Jagah nahi | Result ke neeche cells bhare hain | Neeche ke cells khali karo |
| `####` | Column chhota hai | Width kam | Column chauda karo |

### Example
`=A2/B2` jahan `B2 = 0`, to `#DIV/0!` aata hai.
`=IFERROR(A2/B2, "Zero se divide nahi hota")` lagane par message dikhega.

### Debug tools
**Formulas, Evaluate Formula** (formula step-by-step chalta dekho), **Trace Precedents** (kaunse cells use hue).

### Tip
`IFERROR` har jagah mat lagao. Wo **asli galti bhi chhupa deta hai**. Jahan error aana normal ho, wahin use karo.

---

# Module 2: Formulas and Functions

> **Formula** = tumhara likha hua calculation (hamesha `=` se shuru). **Function** = Excel ka bana-banaya tool (jaise `SUM`).
> Function ka dhaancha: `=NAAM(argument1, argument2, ...)`

---

## 2.1 IF aur Nested IF

### Simple idea
**"Agar yeh sach hai to yeh karo, nahi to woh karo."** Jaise: *agar baarish ho rahi hai to chhata lo, nahi to mat lo.*

### Syntax
```excel
=IF(shart, agar_sach_to, agar_jhooth_to)
```

### Example 1: Pass / Fail

| Name | Marks | Result |
|---|---|---|
| Aman | 72 | `=IF(B2>=40,"Pass","Fail")` gives **Pass** |
| Riya | 35 | `=IF(B3>=40,"Pass","Fail")` gives **Fail** |

### Example 2: Nested IF (IF ke andar IF), Grade
```excel
=IF(B2>=90,"A",IF(B2>=75,"B",IF(B2>=60,"C",IF(B2>=40,"D","F"))))
```

| Marks | Result | Kyun |
|---|---|---|
| 95 | A | pehli shart sach |
| 80 | B | 90 se kam, par 75+ |
| 62 | C | 75 se kam, par 60+ |
| 30 | F | koi shart sach nahi |

### Kaise kaam karta hai
Excel **upar se neeche** shartein check karta hai. **Jaise hi ek sach mili, wahin ruk jaata hai.** Isliye shartein hamesha sahi order mein likho (bade se chhota).

### Aasan tareeka (IFS)
```excel
=IFS(B2>=90,"A", B2>=75,"B", B2>=60,"C", B2>=40,"D", TRUE,"F")
```
`TRUE` aakhir mein "baaki sab" ka kaam karta hai.

### Common galtiyan
- Text ko hamesha `"double quotes"` mein likho.
- Brackets ka count match hona chahiye (jitne `(` utne `)`).

---

## 2.2 IF ke saath AND / OR

### Simple idea
Kabhi ek se zyada shartein check karni hoti hain:

| Function | Kab TRUE | Real-life example |
|---|---|---|
| **AND** | **Saari** shartein sach | "Paisa ho **aur** chhutti ho tabhi ghoomne jaayenge" |
| **OR** | **Koi ek** sach | "Cricket **ya** football ho to khelenge" |
| **NOT** | Shart ulti | "Baarish **nahi** hai" |

### Example: AND
Scholarship tabhi jab Marks 50 ya zyada **aur** Attendance 75% ya zyada:
```excel
=IF(AND(B2>=50, C2>=75), "Eligible", "Not Eligible")
```

| Marks | Attendance | Result |
|---|---|---|
| 60 | 80 | Eligible |
| 60 | 70 | Not Eligible (attendance kam) |
| 40 | 90 | Not Eligible (marks kam) |

### Example: OR
Discount milega agar customer **VIP** hai **ya** bill 5000 se zyada hai:
```excel
=IF(OR(C2="VIP", D2>5000), "Discount", "No Discount")
```

---

## 2.3 COUNTIFS, SUMIFS, AVERAGEIFS

### Simple idea
Sirf **shart puri karne wali rows** ko hi **ginna / jodna / average** nikalna.

| Function | Kya karta hai | Syntax |
|---|---|---|
| `COUNTIFS` | Kitni rows | `=COUNTIFS(range1, shart1, range2, shart2)` |
| `SUMIFS` | Un rows ka total | `=SUMIFS(jodne_wali_range, range1, shart1, ...)` |
| `AVERAGEIFS` | Un rows ka average | `=AVERAGEIFS(avg_wali_range, range1, shart1, ...)` |

> **Dhyan rakho:** `SUMIFS` aur `AVERAGEIFS` mein **pehle woh range aati hai jise jodna/average karna hai**. `COUNTIFS` mein aisa nahi hota.

### Example data

| | A (Region) | B (Product) | C (Sales) |
|---|---|---|---|
| 2 | West | Laptop | 50000 |
| 3 | West | Phone | 20000 |
| 4 | East | Laptop | 45000 |
| 5 | West | Laptop | 55000 |

| Sawaal | Formula | Answer |
|---|---|---|
| West mein kitne Laptop orders? | `=COUNTIFS(A2:A5,"West",B2:B5,"Laptop")` | **2** |
| West Laptop ki total sales? | `=SUMIFS(C2:C5,A2:A5,"West",B2:B5,"Laptop")` | **105000** |
| West ka average sales? | `=AVERAGEIFS(C2:C5,A2:A5,"West")` | **41666.67** |
| 30000 se zyada sales wale orders? | `=COUNTIFS(C2:C5,">30000")` | **3** |

### Conditions likhne ke tareeke

| Chahiye | Likho |
|---|---|
| Barabar | `"West"` |
| Barabar nahi | `"<>West"` |
| Zyada | `">500"` |
| Cell se compare | `">"&E1` |
| "A" se shuru | `"A*"` |
| Teen letter ka word | `"???"` |

---

## 2.4 Excel TEXT Functions

### Simple idea
Text ko **kaatna, jodna, saaf karna, badalna**, jaise kainchi aur gum ka kaam.

| Function | Kaam | Example | Result |
|---|---|---|---|
| `LEFT(t, n)` | Left se n akshar | `=LEFT("Excel",2)` | `Ex` |
| `RIGHT(t, n)` | Right se n akshar | `=RIGHT("Excel",2)` | `el` |
| `MID(t, start, n)` | Beech se | `=MID("Excel",2,3)` | `xce` |
| `LEN(t)` | Kitne akshar | `=LEN("Excel")` | `5` |
| `UPPER / LOWER / PROPER` | Case badalna | `=PROPER("rahul sharma")` | `Rahul Sharma` |
| `TRIM(t)` | Extra space hatana | `=TRIM("  hi   there ")` | `hi there` |
| `CONCAT / &` | Jodna | `=A2&" "&B2` | `Rahul Sharma` |
| `TEXTJOIN(sep, ignore_blank, ...)` | Separator ke saath jodna | `=TEXTJOIN("-",TRUE,"a","b")` | `a-b` |
| `FIND(x, t)` | Position dhundna | `=FIND("@","ab@x.com")` | `3` |
| `SUBSTITUTE(t, old, new)` | Badalna | `=SUBSTITUTE("a-b","-","")` | `ab` |
| `TEXT(value, format)` | Number/date ko format dena | `=TEXT(A2,"dd-mmm-yyyy")` | `09-Dec-2026` |

### Example: Email se username nikalo
Email: `rahul.sharma@mail.com`
```excel
=LEFT(A2, FIND("@",A2)-1)
```
- `FIND("@",A2)` gives `13` (@ 13th position par hai)
- `13-1 = 12` akshar left se, to result `rahul.sharma`

### Example: Naam saaf karna
`"  rAHUL   sHARMA "` par `=PROPER(TRIM(A2))` lagao, to `Rahul Sharma` milega.

### Tip
`FIND` capital/small letters ko alag maanta hai. `SEARCH` nahi maanta.

---

## 2.5 VLOOKUP

### Simple idea
**Telephone directory jaisa:** naam dhundo (pehle column mein) aur uske saamne likha number (kisi aur column se) le aao. **V = Vertical** (neeche ki taraf dhundta hai).

### Syntax
```excel
=VLOOKUP(kya_dhundna, table, kaunsa_column_number, FALSE)
```

| Hissa | Matlab |
|---|---|
| `kya_dhundna` | Jo value dhundni hai |
| `table` | Lookup table (**pehla column wahi hona chahiye jisme dhundna hai**) |
| `column_number` | Result table ke kitne number column mein hai (1, 2, 3...) |
| `FALSE` | **Exact match** (hamesha yahi lagao) |

### Example
Lookup table `F2:H4`:

| F (ID) | G (Name) | H (Price) |
|---|---|---|
| P101 | Laptop | 55000 |
| P102 | Phone | 22000 |
| P103 | Tablet | 18000 |

`=VLOOKUP("P102", F2:H4, 3, FALSE)` gives **22000** (3rd column = Price)
`=VLOOKUP("P102", F2:H4, 2, FALSE)` gives **Phone**

Order sheet ke ID column se poori list ki price nikalne ke liye:
```excel
=VLOOKUP(A2, $F$2:$H$4, 3, FALSE)
```
(Table ko `$` se lock karna mat bhoolo!)

### Limitations
- Sirf **right side** ke columns la sakta hai.
- Column insert karne par `column_number` galat ho sakta hai.
- Pehla column hi lookup column hona chahiye.

---

## 2.6 INDEX aur MATCH

### Simple idea
VLOOKUP ka **zyada taqatwar vikalp**. Do kaam alag-alag:
- **MATCH** batata hai value **kaunsi position** par hai (jaise "yeh 3rd number par hai").
- **INDEX** di gayi position par **kya rakha hai** wo laata hai.

### Example (cinema seat jaisa)
Seat row: `[Amit, Neha, Raj, Sita]`
- `=MATCH("Raj", A1:D1, 0)` gives **3**
- `=INDEX(A1:D1, 3)` gives **Raj**

### Dono ek saath
```excel
=INDEX(H2:H4, MATCH("P102", F2:F4, 0))
```
1. `MATCH("P102", F2:F4, 0)` gives `2` (P102 doosri row mein hai)
2. `INDEX(H2:H4, 2)` gives `22000`

### VLOOKUP se behtar kyun?

| Baat | VLOOKUP | INDEX-MATCH |
|---|---|---|
| Left side lookup | Nahi | Haan |
| Column insert hone par | Toot sakta | Safe |
| Speed (bade data mein) | Slow | Fast |

### Two-way lookup (row + column dono se)
```excel
=INDEX(B2:M20, MATCH("Laptop",A2:A20,0), MATCH("Mar",B1:M1,0))
```
"Laptop" ki row aur "Mar" ka column, dono ke milan wali value.

---

## 2.7 XLOOKUP aur XMATCH (365)

### Simple idea
VLOOKUP + INDEX-MATCH ka **naya, aasan aur behtar** version.

### Syntax
```excel
=XLOOKUP(kya_dhundna, kahan_dhundna, kahan_se_laana, [nahi_mila_to])
```

### Example
```excel
=XLOOKUP("P102", F2:F4, H2:H4, "Nahi mila")
```
Result `22000`. Agar `"P999"` dhundo to `Nahi mila` aayega (IFERROR ki zaroorat nahi).

### Fayde

| Feature | VLOOKUP | XLOOKUP |
|---|---|---|
| Left side lookup | Nahi | Haan |
| Column number ginna | Haan | Nahi |
| Default exact match | Nahi | Haan |
| Nahi mila ka message | IFERROR chahiye | Built-in |
| Kai columns ek saath | Nahi | Haan (`G2:H4` do) |

### XMATCH
`MATCH` ka naya version: position batata hai.
```excel
=XMATCH("P102", F2:F4)   gives 2
```

---

## 2.8 INDIRECT

### Simple idea
**Text ko address mein badal deta hai.** Jaise kisi ko "Ramesh ka ghar" bolne se wo ghar ka pata samajh jaye.

### Example 1
`A1` mein likha hai `B5`, aur `B5` mein `100` hai.
```excel
=INDIRECT(A1)    gives 100
```

### Example 2: Sheet ka naam badalte rehna
Cell `A1` mein sheet ka naam (`Jan`) likha hai:
```excel
=INDIRECT(A1&"!B2")           // Jan sheet ke B2 ki value
=SUM(INDIRECT(A1&"!B2:B10"))
```
`A1` mein `Feb` likhte hi formula Feb sheet se data laayega.

### Dependent dropdown (sabse popular use)
Pehla dropdown: Category (Fruits / Veggies). Doosra dropdown: us category ke items.
1. Fruits ki list ko Named Range do: `Fruits`. Veggies ko: `Veggies`.
2. `A2` mein Category dropdown banao (List: `Fruits,Veggies`).
3. `B2` par Data Validation, List, Source: `=INDIRECT(A2)`
4. `A2` mein `Fruits` chuno to `B2` mein sirf fruits ki list dikhegi.

### Dhyan rakho
`INDIRECT` bahut baar recalculate hota hai ("volatile"), bade data mein file slow kar sakta hai.

---

## 2.9 OFFSET

### Simple idea
**"Is cell se itne kadam neeche aur itne kadam right chalo."** Jaise GPS ka direction.

### Syntax
```excel
=OFFSET(shuru_ka_cell, kitni_row_neeche, kitne_column_right, [height], [width])
```

### Example

| | A |
|---|---|
| 1 | 10 |
| 2 | 20 |
| 3 | 30 |
| 4 | 40 |

- `=OFFSET(A1, 2, 0)` gives A1 se 2 neeche = `A3`, yaani **30**
- `=SUM(OFFSET(A1, 1, 0, 3, 1))` gives A2 se 3 rows = `A2:A4`, yaani 20+30+40 = **90**

### Kahan kaam aata hai
Dynamic range, **rolling average** (pichhli 3 values ka average), jo range data badhne par khud adjust ho.
```excel
=AVERAGE(OFFSET(A2, COUNT(A:A)-3, 0, 3, 1))
```

---

## 2.10 Date aur Time Functions

### Simple idea
Excel mein **date asal mein ek number hota hai** (1 Jan 1900 se kitne din hue). Isliye dates par jodna-ghatana ho sakta hai.

| Function | Kaam | Example | Result |
|---|---|---|---|
| `TODAY()` | Aaj ki date | `=TODAY()` | aaj ki date |
| `NOW()` | Aaj ki date + time | `=NOW()` | date + time |
| `DATE(y,m,d)` | Date banana | `=DATE(2026,12,9)` | 09-12-2026 |
| `YEAR / MONTH / DAY` | Hissa nikalna | `=MONTH(A2)` | mahina number |
| `WEEKDAY(d,2)` | Din ka number (Mon=1) | `=WEEKDAY(A2,2)` | 1 se 7 |
| `EOMONTH(d,0)` | Mahine ka aakhri din | `=EOMONTH(A2,0)` | last date |
| `EDATE(d,n)` | n mahine baad | `=EDATE(A2,3)` | 3 mahine baad |
| `DATEDIF(s,e,"Y")` | Saal/Mahine/Din ka antar | `=DATEDIF(A2,TODAY(),"Y")` | umar (years) |
| `NETWORKDAYS(s,e)` | Kaam ke din (Sat-Sun chhodkar) | `=NETWORKDAYS(A2,B2)` | count |
| `HOUR / MINUTE` | Time ka hissa | `=HOUR(A2)` | ghanta |

### Example 1: Umar (age) nikalna
Janam tithi `A2 = 15-05-2005`:
```excel
=DATEDIF(A2, TODAY(), "Y")
```

### Example 2: Delivery mein kitne din lage
Order `A2`, Delivery `B2`:
```excel
=B2-A2
```
(Result ko **General/Number** format mein dikhao, date format mein nahi.)

### Example 3: Due date
Invoice date + 30 din: `=A2+30`.
Der se kitne din? `=MAX(0, TODAY()-C2)`.

### Example 4: Date se mahina ka naam
```excel
=TEXT(A2,"mmmm")    gives December
=TEXT(A2,"dddd")    gives Wednesday
```

---

## 2.11 Maths Functions

| Function | Kaam | Example | Result |
|---|---|---|---|
| `SUM` | Jodna | `=SUM(A1:A3)` | total |
| `AVERAGE` | Average | `=AVERAGE(A1:A3)` | average |
| `MIN / MAX` | Sabse chhota/bada | `=MAX(A1:A3)` | sabse bada |
| `COUNT` | Numbers ginna | `=COUNT(A1:A3)` | ginti |
| `ROUND(n,d)` | d decimal tak round | `=ROUND(3.456,1)` | 3.5 |
| `ROUNDUP / ROUNDDOWN` | Zabardasti upar/neeche | `=ROUNDUP(3.01,0)` | 4 |
| `INT` | Decimal hatana | `=INT(5.9)` | 5 |
| `MOD(n,d)` | Baaki (remainder) | `=MOD(10,3)` | 1 |
| `ABS` | Negative hatana | `=ABS(-5)` | 5 |
| `POWER(n,p)` | Power | `=POWER(2,3)` | 8 |
| `SQRT` | Square root | `=SQRT(25)` | 5 |
| `CEILING(n,m)` | Multiple tak upar | `=CEILING(23,5)` | 25 |
| `SUMPRODUCT(a,b)` | Guna karke jodna | neeche dekho | |
| `RANDBETWEEN(a,b)` | Random number | `=RANDBETWEEN(1,6)` | 1 se 6 |

### SUMPRODUCT (bahut kaam ka)

| Item | Qty | Price |
|---|---|---|
| Pen | 5 | 10 |
| Book | 2 | 100 |
| Bag | 1 | 500 |

Total bill = (5x10) + (2x100) + (1x500) = **750**
```excel
=SUMPRODUCT(B2:B4, C2:C4)   gives 750
```
Alag "Total" column banaye bina hi!

### MOD ka use
Even/Odd check: `=IF(MOD(A2,2)=0,"Even","Odd")`.

---

## 2.12 FILTER Function: Kai Outputs Ek Saath (365)

### Simple idea
VLOOKUP sirf **pehla match** deta hai. `FILTER` **saare matches** ek saath laa deta hai aur neeche khud faila (spill) deta hai.

### Syntax
```excel
=FILTER(data_range, shart, [agar_kuch_nahi_mila])
```

### Example

| A (Name) | B (Region) | C (Sales) |
|---|---|---|
| Amit | West | 500 |
| Neha | East | 700 |
| Raj | West | 900 |

```excel
=FILTER(A2:C4, B2:B4="West", "Koi nahi")
```
Result: Amit aur Raj ki poori rows ek saath.

### Do shartein
```excel
=FILTER(A2:C4, (B2:B4="West")*(C2:C4>600))     // AND (dono)
=FILTER(A2:C4, (B2:B4="West")+(C2:C4>600))     // OR (koi ek)
```
Yaad rakho: AND ke liye `*` (guna), OR ke liye `+` (jod).

### Combo
```excel
=SORT(UNIQUE(FILTER(B2:B100, C2:C100>500)))
```
(500 se zyada sales wale regions ki unique, sorted list.)

### Dhyan rakho
Result ke **neeche ke cells khali** hone chahiye, warna `#SPILL!` aayega.

---