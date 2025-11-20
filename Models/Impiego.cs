namespace B_U1_S3_G4_ES.Models
{
    public class Impiego
    {
        public int IDImpiego { get; set; }
        public string Tipo { get; set; }
     
        
        // Foreign Key
         public DateTime Assunzione { get; set; } 

    }
}
