namespace Ecommerce.Models
{
    public class SeparacaoPedidoViewModel
    {
        public int IdPedido { get; set; }
        public string? DataVisual { get; set; } 
        public string? Cliente { get; set; }
        public string? Cpf { get; set; }
        public string? NomeProduto { get; set; }
        public int Quantidade { get; set; }
        public decimal ValorTotalPedido { get; set; }
        public string? StatusPedido { get; set; }
    }
}
