package org.mypackage.student;

import java.time.LocalDate;
import java.time.Period;

public class StudentHandler {
    private String name;
    private LocalDate birthdate;

    public StudentHandler() {}

    // Getter y Setter del nombre
    public String getName() { 
        return name; 
    }
    public void setName(String name) { 
        this.name = name; 
    }

    // Getter y Setter de la fecha de nacimiento
    public LocalDate getBirthdate() { 
        return birthdate; 
    }
    public void setBirthdate(LocalDate birthdate) { 
        this.birthdate = birthdate; 
    }

    // Método para calcular edad
    public int getAge() {
        if (birthdate == null) return 0;
        return Period.between(birthdate, LocalDate.now()).getYears();
    }
}
