# Εγκατάσταση πακέτων προαπαιτούμενα για εγκατάσταση και εκτέλεση του MyPISA4U
install.packages(c("tidyverse", "survey", "grid", "gtable", "gridExtra", "readxl", "glue", "stringr", "writexl", "openxlsx", "ggplot2", "ggtext", "tidyr", "esquisse", "haven", "plotly"))

# Εγκατάσταση και φόρτωση πακέτου MyPISA4U
install.packages("http://pisa4u.gr/ext-files/pack/MyPISA4U_0.0.9.zip", repos = NULL, type = "win.binary")
library(MyPISA4U)

## Ενδεικτικές εντολές εκτέλεσης
# 1) Περιγραφικά, μία χώρα, ποσοτική μεταβλητή
mypisa_describe(
  countries = c("IRL"),
  vrl = list("2015"="ESCS", "2018"="ESCS", "2022"="ESCS"),
  var_type = "Quantitative",
  lang = "en",                
  export_excel = FALSE,
  file_path = NULL
)

# 2) Περιγραφικά, μία χώρα, κατηγορική μεταβλητή
mypisa_describe(
  countries = c("GRC"),
  vrl = list("2015"="ST034Q01TA", "2018"="ST034Q01TA", "2022"="ST034Q01TA"),
  var_type = "Categorical",
  lang = "el",                
  export_excel = TRUE,
  file_path = "C:/Users/User/Downloads/ST184Q01HA.xlsx"    # προσθήκη διαδρομής αποθήκευσης αρχείου excel
)

# 3) Γράφημα, πολλές χώρες, ποσοτική μεταβλητή
mypisa_plot(
  countries = c("IRL", "PRT", "GRC"),
  vrl = list(
    "2015" = "ESCS",
    "2018" = "ESCS",
    "2022" = "ESCS"
  ),
  var_type = "Quantitative",
  quant_plot_type = "boxplot",  # "line" ή "bar ή boxplot"
  lang = "el",                  # "en" για αγγλικά ή "el" για ελληνικά
  interactive_plot = FALSE
)

# 4) Γράφημα, πολλές χώρες, κατηγορική μεταβλητή
mypisa_plot(
  countries = c("GRC", "PRT"),
  vrl = list(
    "2015" = "ST034Q01TA",
    "2018" = "ST034Q01TA",
    "2022" = "ST034Q01TA"
  ),
  var_type = "Categorical",
  lang = "en",            # "en" για αγγλικά ή "el" για ελληνικά
  interactive_plot = FALSE
)