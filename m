Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.106
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796879801;
	b=0G3gkj0aajh1jhhi7GbMJzpXV/O2XSYOgHPZYsdqaYtY2YxIiKTR3o0MgGX/d/LnA7El
	 ZH/Qa0yceaJ8p8JB5PXAZ91wT9pilPgnJ0HsRTDKC/46g5ClIdfj8mJwhdTqKSKsVQ41j
	 vcWqmFai4brDA1pdzAnzmuTHSFFpLZqdZkWi3HuOr49yrO1q77K8uM1e/wdy9xif7cCVJ
	 YBBb2pe+v8YC/zyoG0udy4UjrjesB65ZyKFNwaN3+kGVtpn3N3rccqV/Qw/0q5S4r3hRK
	 9fbDJPBHTYBInLIwwEmQD4yxulgT0IOhEt+XHZV9FU6QjtIFJDjdKQcN+juvvKiyrwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879801;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JJ0XU2jrrd8u072RJCvW+D4Ns9UbxBO0P80RIpNePh0=;
	b=QCp0L1UvZGsdmTYPAwDsu0XyL5MXZpSAoBI4RlZp3qg4YdeDQCvrJ13HH3M9lhfuCEF9
	 F/TKlFIvhm7s/2t2xtxAOCFsPa3K7Dn/cn+3rJhYU912Koji594JB51f7k3BrwvvoSdIC
	 Z0KvKmC81czuvYzxnz7TJIXJqEyrNTngKdj7pobSQ0q2azDywyBe7xMQkOR6+49Z+G49z
	 qlYgYUKc675AomhjDbQvToOzx5oZdgINpqbasYeM5NT/SKf8ki3MrWKdfu+5x5SAGLFGv
	 tZby2Z63Jy/t5QOYfmlgKs+OXSB6DpW83Erftr84HeJXEKEqwMsJu1EdrC9rsFpcY7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=wyS5UEaN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.106
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11020106.outbound.protection.outlook.com [52.101.228.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D563606A325
	for <ntb@lists.linux.dev>; Thu, 10 Dec 2026 05:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D563606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=wyS5UEaN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k9p5xNMZ2dBTHjK70Y70Zh0hqCxe2s13EOD5qv6KoBnEP1ICDM6R3lkeIz3iUzs+PPWsK/RecVVKZUh1LROTuq800Vep9DyVCbqJdNp/+POmyD0c6PemCWHjMellwiowUnFUVzOSmdvqbOQwL/LYRGo9NIf3b4l+fz1Wnq4Ssgezr5Sf68YlP4wEKTAzt4Zf3e+gAmn1bDkEOwZb4N/Nh/BqmLbN96eNrIJkDo1MVJA2TvYsh6nDHci8Ii2SBBxJIH63omNhm3NYgG0785etu4400N2MPu/C3aoekcG0AlhPkKFOCh9tei2JEr8UxViEPxmIfvnEQG7SdzSI71G1Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JJ0XU2jrrd8u072RJCvW+D4Ns9UbxBO0P80RIpNePh0=;
 b=kGt6bMu95sWQ1Gk1u5uwAuh3wQDpclun8ugEzUM/qPuLcLxIjLIqvCrYNvzQJJvF7AiD9Z+pHSaYrM0E9lvO282MhTeF3yiAcomQUC+HkFO9MrLVmJjEdtVxMQ61g45/GDFnQmmNtMDAKhmm8O9KpTnRa4JgLw2KHWiOGxtqNxICR3A/Eot5pfm1i6pPs0U3vRyOUSd1RkwzN33B3VaWpxaR1chvm70H5FJFaCAUKgDqjcpr3jqsoiMSHItJSpnaetOzqXl6dl1adHrcC8LaI/t6R5opFj06Z6kJ5WODmHkQGUCRHgfY/GJXGsrSUkf0/+dIVTDFtAW73ClzqmR+Eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JJ0XU2jrrd8u072RJCvW+D4Ns9UbxBO0P80RIpNePh0=;
 b=wyS5UEaNtEucmevKKAxImg3dtliDFtXvnWpm24f8u/D6Rj9YQUpPCQUSq5HDTHpqqrZ0FV+qgHOIRKxDl/Bsxs9JSYV5AD8n2oIcAWZfRo5j051+4NJKM9ah+SKv6SFoweT5cyUXJO/SFccsIoS50h5xO/dF1u6agSzSFuvhW9M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by OSOP286MB7918.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:47a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 05:16:37 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 05:16:37 +0000
Date: Thu, 10 Dec 2026 14:16:35 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Jon Mason <jdmason@kudzu.us>, 
	Allen Hubbe <allenbh@gmail.com>, Logan Gunthorpe <logang@deltatee.com>, 
	Frank Li <Frank.Li@kernel.org>, ntb@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late
 link cleanup
Message-ID: <axolpjkthP4dLwJH@z790sl>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
 <axa_BkalxhmrR1nb@z790sl>
 <41bfe971-aed9-4147-be1d-22c33b8c9f82@intel.com>
 <aximxIOHIYGYMAWw@z790sl>
 <568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com>
 <20261209175253.12896-1-kaynak.oguzhan0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209175253.12896-1-kaynak.oguzhan0@gmail.com>
X-ClientProxiedBy: TYCP286CA0311.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38b::6) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|OSOP286MB7918:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a14c7f4-f5f9-49e9-ca75-08df567cc3be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|376014|1800799024|56012099006|4143699003|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	/HC/45oNI1GLsiLF6nkuQm0BaNokNAB3WOwsqHSdiegbRisEtd+kXtJpC6Ucp9m+dhb6tghFCytJID5Yd3O79+Pq+SVpeHZP1rPIQ0Zild5OSpP8X0ytuyC/K2ePa8GCyShtPtkxYUXfyAP02dYQ8fOAE1ykC9PkY5XAtaYSbwpHtm6TiyXpLOJvTdVsXMhy1X4vvq1xsrmOEFGaBt/rh5aYow/1wlvmX/fpgCWGC13VObPyOaZeZDDCqCHt16kUnItNOlfw4J6G6e1HE89uPvZzUbnDSNETLhp7rsXIrAwc6RqIb7qyac5WrIHUfAPSB6n5NmWvmA+/t3ZyDixebypS0YV3IBiwtfhVn9U+EicwvaAs31liRp46SRnghw0fGiIJtjQEyDueD1wwQwJYALdEW48IAbiXLyybstIohKH/8yrasSOJRAMt8z02QvQwpZLu4JChYCQoWFDNrqPIxeF8JIy0vrOmXALP4BDHvqQx+2+sQGUX/jmMZfwT5vKE8JaXiMYJj/M3fdZlrNbccl6G0P2VXjLk12P62n4g1+LaSh83m9fURXGbOHoVgBNZhpqyt7ZvazCtUSxSn1vwr5JoHD067wizoPqYl9GbrJtt+iCCzUASnT7f2g4Fzhx6
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YUFqjoGDos6tmJD1hOmUrX2W2dsrZwC3o9BF0/AZKRN7/O5cfmybdzrO7E1w?=
 =?us-ascii?Q?gINzOhhvSgolHSCaLiffA28F6p4NoViWt7/HAyBsgFlCy3fE2VPKMiQEYXM1?=
 =?us-ascii?Q?SLm/c5ymfVWLTFizzIcDNHgg7z3EzvFKm93D+DTqRY8pvOu474wA7s2qnFTq?=
 =?us-ascii?Q?d/O/fy4vBn/shZOBBMsGvWX4Be+FlNdlirEDswl9Lo+Bt4/MuoLptsQZS4nl?=
 =?us-ascii?Q?iYv3W5r6nZ5wA6+4tNkucez8heVtZcJ0WKXcF0Z2wfPqnd2Xfer7QDgHel0A?=
 =?us-ascii?Q?KgxOLTqOUg31SYpg1CKOUPe4gYjMmwFIL75ziWqVkXrc1UHrhQitOi3CKjPh?=
 =?us-ascii?Q?S1bN0BNPxzEebw9K+HeeiEv1ZWm4bHPDXmEqbNO1QAYWsRdzlIvcAA/J+YOo?=
 =?us-ascii?Q?rSVq49YxPnOOIV77afPAbsRTwm975IHClZEny+bBzrPziupmQ8jdov7WcS4N?=
 =?us-ascii?Q?5BQus/ZrUqJtPICq2ygtyvfgj6ybXgm12Jtue3CBLnW81rFP2ZxSQmDJXbhS?=
 =?us-ascii?Q?vdj2pUJQQIwVfxW29fbM2Ebw80vi6PkMcyoSqcGxKjVitdoPniyXll2nrs4Q?=
 =?us-ascii?Q?5FTU1xgwAacOr5EuDukGl+LSZM0PyCh+UX7mFH9g/CsLcjwfYSBx5vat/4Ji?=
 =?us-ascii?Q?SvjV29ErYfIn8DdNBMHz3AXMp0PIRWgE5qionkUNWqLkL8LjAX/rcUqjPhoc?=
 =?us-ascii?Q?dLpRvN9f0HNkonGZC/8oAJSlPNoV7HAQGdKz9JOPucx3llmhra/DUDFiIal1?=
 =?us-ascii?Q?zJ3zU25U81KICQEICTGfD5o9qf/dOuuq8mRDvfCk/GOtnTIxY+S3ESPEkjyH?=
 =?us-ascii?Q?4Ub3Z1DNFUUWMYHmxZJ7ROZPM075BG/+9JWfGbNfKn3Jua4lJXj5/J7hi4MM?=
 =?us-ascii?Q?r3Jgq3j1Kc+JLrhNWIdpwtWkEPOqSZIySHUNsMqXJW1M9Ebtn71PulY4bUeI?=
 =?us-ascii?Q?b8PcpJSqev+M/boSlkUbPdzsKxibcu3dK2mr54uw7PRqQby0OaSmludAE3iW?=
 =?us-ascii?Q?GXVQlT51rn5dTla3pxwKiBjptZiuhkiayfK6/3TqoKmRoxnJS2KPOR1DH6uH?=
 =?us-ascii?Q?Stw0MZ/L3m5buykd3AIq4cArYKejI5iUEClcxO3Gume1GLDVVR+DqmD2Yda/?=
 =?us-ascii?Q?X0vx6H4KDCZjljPufNQz7n+QlR0NsVLMI+kt7mL/dKPmVGpt+DD11b6yDzA+?=
 =?us-ascii?Q?8ed1n4VJrtLFayWX1a7fiNqAOJYYi6rOkMoeSDqmjo+b+jYeDCN10o7IogKj?=
 =?us-ascii?Q?tezeQ/KaI9AGSjz5c3pM6RzMlt9tLR3SSKFcRwhdd8HmnwoWoXoDg3Xz9oJo?=
 =?us-ascii?Q?0ihP8DWLkion4Z1+7qsRpEb4GS3RqugIlRNrjTvWW1M6xFD4KgxTIMUTt/6u?=
 =?us-ascii?Q?Z1Xx1H4h0/rEUksYUdQLcIhyk3OgR/mypc12Dw1A1dn72km7ILSyQQIYcbLt?=
 =?us-ascii?Q?T4jvgBitvhK0HjLYqyxbi3sFhCJ/o0V+8Qe1NtWCNnnHymAGATghwSB2Yi3+?=
 =?us-ascii?Q?4OWx+uNkybq0RwFAZcsxUpDdCFC9iWMbsDFmBNatDC4p0oydHhhNG7AcSFYb?=
 =?us-ascii?Q?dTqzwxo7K9ssCG74Utq3kAIMNWlCFBpfNRVYCv7aSyPIoCcfnBUWH1zZEsiQ?=
 =?us-ascii?Q?4Z6SXX8xhhabup6P/F4Dwvlb5dflOaEx+M71PqG9cJEzfU3NQ1aXu/WMzC1n?=
 =?us-ascii?Q?EE9aCvYlviLY8mrDs7FHjEIY0ghHydXjFqgVwJrJiudBlwVq6EhZesDDg+Ti?=
 =?us-ascii?Q?Rux6usK8oOEQ61w+Wiz4UtIK3s4QQJNiJHHR2E+nMT6q6AY/b/yO?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a14c7f4-f5f9-49e9-ca75-08df567cc3be
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:16:37.1896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1LvF3DZu0I0aJnv0mDLYwDRE8fn+0ThMhdimnTzZtki6sKYxC290itQ69m4CZLZ/wNqAeWZJfF6WqG7IE5MKQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOP286MB7918

On Wed, Dec 09, 2026 at 08:52:53PM +0300, Oguzhan KAYNAK wrote:
> On 12/9/26 8:25 AM, Dave Jiang wrote:
> > Oguzhan, if you agree with this direction, feel free to take the
> > concept or patches and continue with it to upstream. Thanks!
> 
> Thanks Dave and Koichiro for your valuable comments and guidance. One
> link work with the VERSION read-back looks right to me. Please consider
> my RFC withdrawn; I'll work on this.
> 
> I'll test the POC on qemu-ntb on top of v4, including one end running v4
> without the POC, and if that looks good, post it on top of Koichiro's v4
> unless he would rather fold it into a v5.

Either is fine by me, to be honest. :)

> I don't have NTB hardware, so
> tests of the read-back on real devices would help a lot.
> 
> Koichiro, separately I have a fix for a use-after-free of the MW buffer
> through qp->remote_rx_info. It points into that buffer, and
> ntb_transport_tx_free_entry() reads it without a lock from ntb_netdev's
> xmit, TX completion and tx_timer. When the link drops without a QP
> link-down message, the link-down cleanup frees the MW in ntb_free_mw()
> while one of those can still be reading it. 13/15 clears the pointer,
> but a reader that loaded it just before can still read the buffer
> after it is freed. The fix goes on top of your 12/15 and 13/15. Would
> you like to take it into a v5, or should I post it on its own on top of
> v4?

Thanks for working on this. I left it for separate work to keep the series
small and easy to review [1]. I didn't expect this series to stay in limbo this
long, though.

So, either is fine by me here too. If you have the bandwidth, another option
would be for you to pick up the v4 series and post a v5 with the read-back
changes and your fix folded in.
What do you think? I'd be happy to help review v5 in that case.
Given that v4 already has 15 patches and already got Reviewed-by, I'd appreciate
any thoughts from Jon, Dave or Allen on folding both changes into v5.

Thanks for chasing down all the details!

[1] https://lore.kernel.org/r/hkrizcxjisnrkedwzycnkvhxynncgj66oj7crozf5ynuz4ys6c@7i7tixcnt2oa/

Best regards,
Koichiro Den

> 
> Thanks,
> Oguzhan
