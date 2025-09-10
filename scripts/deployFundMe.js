// import ethers.js
// create main function
// execute main function

const { ethers } = require("hardhat") 

async function main() {
    // create factory 
    const MyERC20Factory = await ethers.getContractFactory("MyERC20")
    console.log("contract deploying")
    // deploy contract from factory
    // const myERC20 = await MyERC20Factory.deploy(10)
    const myERC20 = await MyERC20Factory.deploy("MyToken", "MTK", 10)
    await myERC20.waitForDeployment()
    console.log(`contract has been deployed successfully, contract address is ${myERC20.target}`);

    // verify fundme
    // if(hre.network.config.chainId == 11155111 && process.env.ETHERSCAN_API_KEY) {
    //     console.log("Waiting for 5 confirmations")
    //     await fundMe.deploymentTransaction().wait(5)
    //     await verifyFundMe(fundMe.target, [300])
    // } else {
    //     console.log("verification skipped..")
    // }
    //
    // // init 2 accounts
    // const [firstAccount, secondAccount] = await ethers.getSigners()
    //
    // // fund contract with first account
    // const fundTx = await fundMe.fund({value: ethers.parseEther("0.5")})
    // await fundTx.wait()
    //
    // console.log(`2 accounts are ${firstAccount.address} and ${secondAccount.address}`)
    //
    // // check balance of contract
    // const balanceOfContract = await ethers.provider.getBalance(fundMe.target)
    // console.log(`Balance of the contract is ${balanceOfContract}`)
    //
    // // fund contract with second account
    // const fundTxWithSecondAccount = await fundMe.connect(secondAccount).fund({value: ethers.parseEther("0.5")})
    // await fundTxWithSecondAccount.wait()
    //
    // // check balance of contract
    // const balanceOfContractAfterSecondFund = await ethers.provider.getBalance(fundMe.target)
    // console.log(`Balance of the contract is ${balanceOfContractAfterSecondFund}`)
    //
    // // check mapping
    // const firstAccountbalanceInFundMe = await fundMe.fundersToAmount(firstAccount.address)
    // const secondAccountbalanceInFundMe = await fundMe.fundersToAmount(secondAccount.address)
    // console.log(`Balance of first account ${firstAccount.address} is ${firstAccountbalanceInFundMe}`)
    // console.log(`Balance of second account ${secondAccount.address} is ${secondAccountbalanceInFundMe}`)
    
}

async function verifyFundMe(fundMeAddr, args) {
    await hre.run("verify:verify", {
        address: fundMeAddr,
        constructorArguments: args,
      });
}


main().then().catch((error) => {
    console.error(error)
    process.exit(0)
})