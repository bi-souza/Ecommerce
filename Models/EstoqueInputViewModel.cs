using System.ComponentModel.DataAnnotations;

namespace Ecommerce.Models; 
public class EstoqueInputViewModel
{   

    [Required(ErrorMessage = "O período é obrigatório.")]
    [Range(0, 365, ErrorMessage = "O período deve estar entre 0 e 365 dias.")]
    public int DiasRecentes { get; set; } 
}