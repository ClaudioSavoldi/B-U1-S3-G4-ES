namespace B_U1_S3_G4_ES.Models
{
    public class Impiegato
    {
        public int IDImpiegato { get; set; }
        public string Cognome { get; set; }
        public string Nome { get; set; }
        public string CodiceFiscale { get; set; }
        public int Eta { get; set; }
        public decimal Reddito { get; set; }
        public bool Detrazione { get; set; }     
        public List<Impiego> Impieghi { get; set; } = new List<Impiego>();
    }
}
