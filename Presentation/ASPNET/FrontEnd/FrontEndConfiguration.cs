using System.Threading.Tasks;
using Microsoft.AspNetCore.Http;

namespace ASPNET.FrontEnd;

public static class FrontEndConfiguration
{
    public static IServiceCollection AddFrontEndServices(this IServiceCollection services)
    {
        services.AddRazorPages(options =>
        {
            options.RootDirectory = "/FrontEnd/Pages";
        });
        return services;
    }

    public static IEndpointRouteBuilder MapFrontEndRoutes(this IEndpointRouteBuilder endpoints)
    {
        endpoints.MapRazorPages()
            .WithStaticAssets();
        
        // Redirect bare /Accounts to the login page to avoid a 404 when someone visits /Accounts
        endpoints.MapGet("/Accounts", context =>
        {
            context.Response.Redirect("/Accounts/Login", permanent: false);
            return Task.CompletedTask;
        });
        return endpoints;
    }
}
