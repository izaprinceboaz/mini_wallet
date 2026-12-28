package rw.bk.mini_wallet;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.ConfigurableApplicationContext;

import rw.bk.mini_wallet.service.WalletService;

@SpringBootApplication
public class MiniWalletApplication {

	public static void main(String[] args) {
		ConfigurableApplicationContext context = SpringApplication.run(MiniWalletApplication.class, args);
		context.getBean(WalletService.class).printReport();
	}

}
