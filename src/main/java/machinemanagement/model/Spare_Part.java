package machinemanagement.model;

public class Spare_Part {

    private String Name; //Name of spare part
    private int Particular_number; // The unique number 
    private long Price; //The price of the spare part

    public Spare_Part(String Nm, int Pt_Num, long Pri) {
        this.Name = Nm;
        this.Particular_number = Pt_Num;
        this.Price = Pri;
    }

    public String getName() {
        return Name;
    }

    public int getParticular_number() {
        return Particular_number;
    }

    public long getPrice() {
        return Price;
    }

    public void setPrice(long newPrice) {
        this.Price = newPrice;
    }

    @Override
    public String toString() {
        return "Name: " + getName() + " - Particular Number: " + getParticular_number() + " - Price: " + getPrice() + " $";  
    }
}

