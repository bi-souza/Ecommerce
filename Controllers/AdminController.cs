using Microsoft.AspNetCore.Mvc;
using Ecommerce.Repositories;
using Ecommerce.Filters; 
using Ecommerce.Models;

namespace Ecommerce.Controllers;

[RequireAdmin]
    public class AdminController : Controller
    {
        private IProdutoRepository produtoRepository;
        private IPedidoRepository pedidoRepository;

        public AdminController(IProdutoRepository produtoRepository, IPedidoRepository pedidoRepository )
        {
             this.produtoRepository = produtoRepository;
             this.pedidoRepository = pedidoRepository;
        }
        
        public ActionResult Dashboard()
        {            
            return View();
        }
        
        [HttpGet]
        [RequireAdmin] 
        public ActionResult EstoqueDemanda()
        {
            return View(new EstoqueInputViewModel());
        }

        [HttpPost]
        [RequireAdmin]    
        public ActionResult EstoqueDemanda(EstoqueInputViewModel inputModel)
        {        
            if (!ModelState.IsValid)
            {                
                return View(inputModel); 
            }            
            
            var relatorio = produtoRepository.ReadEstoqueDemanda(inputModel.DiasRecentes);
            
            ViewBag.Relatorio = relatorio;             
            
            return View(inputModel);
        }        

        [HttpGet]
        public ActionResult SeparacaoPedido(DateTime? data)
        {            
            if (!data.HasValue)
            {           
                ViewBag.DataAtual = "";
                ViewBag.MensagemInicial = "Selecione uma data para gerar o relatório de separação.";     
                return View(new List<SeparacaoPedidoViewModel>());
            }
            
            var dados = pedidoRepository.ObterPedidosParaSeparacao(data.Value);
                        
            ViewBag.DataAtual = data.Value.ToString("yyyy-MM-dd");
            
            return View(dados);
        }
        
    }