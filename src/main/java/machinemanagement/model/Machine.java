package machinemanagement.model;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

public class Machine {
    
    private String MC_Name; //Machine name
    private HashMap<Integer, Spare_Part> Sp_Part; //Using hash map to store spare part 
    
    public Machine(String Nam) {
        this.MC_Name = Nam;
        this.Sp_Part = new HashMap<Integer, Spare_Part>();
    }
    
    public String getName() {
        return MC_Name;
    }
       
    public List<Spare_Part> getAllSpareParts() {
        return new ArrayList<>(Sp_Part.values());
    }
    
    public Spare_Part findByNumber(int number) {
        return Sp_Part.get(number);
    }

    public void addSparePart(String Nm, int Pt_Num, long Pri) {
        if (!Sp_Part.containsKey(Pt_Num)) {
            Spare_Part newSparePart = new Spare_Part(Nm, Pt_Num, Pri);
            Sp_Part.put(Pt_Num, newSparePart);
        }
    }

    public void updateSparePartPrice(int Pt_Num, long newPrice) {
        Spare_Part existed = Sp_Part.get(Pt_Num);
        if (existed != null) {
            existed.setPrice(newPrice);
        }
    }

}

