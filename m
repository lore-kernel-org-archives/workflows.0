Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050900;
	b=ahSBARyDsmaskIBc2VfV99vbrNWio0SxkV/EbCS3LL23XtbJL5R+CYKg0NJrHJiKZzUj
	 wMyudxmUyU1gB/vwRTu3/q7zhVpYoTsYspP3NN/BstoAQ4Q47q0EUFjlHKckzJfngFDAd
	 9zZkdJNlfmvdxHGsbGA73HTfb/jB1ODCJ1Fu4cPB1DDnTiEKf/GOYR+kr8svlLuCugPNX
	 nVHKmCWBeVRwmWF+H9CejzBSS/gYQfCHOsVmSb91z+5DpyKVkxE7YpKHzDXd5BdBBJNlK
	 Jzo2OYw/JqdP3B8p5+IvKWodXUdUadFmEa7hOdBRnhGrDRhjkX55yURYQKypUZWg/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=m/83qnj3FdKLLOkd0fJ+McIEgtLvuHeGV0uXLQueG1g=;
	b=vSYBGRyeLMBSwQ9gL4p0Ao0Egnkod+v+y/FjEe7a2790gk6obja293DavXg8fBh6dRz6
	 RnO0YaLuV30k1mFxLerlmNDTSqRu/jg63SedJPCZ9pfGdZ3IpgQFeeOUiXY3D3u9/bRCg
	 AFfC+awVr9YTepHhMmrw9++nhpBwIPqG6mYXx3FgDyX+0+GaYpCiu44r8GKnuBI/Z/lrc
	 6ZE5VJo6k4Dj3MTLIDpzs2Du2BX3a8cmzxensjQh7b7JZOJf63dbvZj+BqYnX723FzmYn
	 IOVk8z9eJTNHDgxk1pQwE9KczNYfYPdA4x/C/Q6EqvLWloEryiLTSx1QU+FeEAK0SNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRMENTw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AC2606A32A;
	Mon, 30 Nov 2026 15:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRMENTw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C964D1F000C1;
	Mon, 30 Nov 2026 15:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050900;
	bh=m/83qnj3FdKLLOkd0fJ+McIEgtLvuHeGV0uXLQueG1g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gRMENTw0WDgD/klnEnmW9vsFMLv4I0ZHjBo37XxLbahX5xu1Yic1DoIKhjaEMg7a0
	 p1poGcdCbwCENsLtVqJEhnWvaLP6UXwk71XSnjRBp72TYHhk2yEZkwbQ5O8GIioTfZ
	 HuMCiGx6E+TNAZ+DbjiU+hn0o0JQZIIXtRpcNN/Es3jwRZrO9huYq5pKDohcI2y0di
	 KRmhUmnJO60lQoz6hSLx44DqyDn0SmRJU0aWSlINVE7OHdelJuSKFF12giSQfvZKB3
	 vGQ3dpyjsMLho92Nk3CFEUrYxnJtKKAxd05r77TE1bk+X1m6XXaHSsbmMoMTPRGQdf
	 TluUypYsQpigw==
Date: Mon, 30 Nov 2026 15:01:33 +0000
From: Mark Brown <broonie@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Willy Tarreau <w@1wt.eu>, Leon Romanovsky <leon@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Borislav Petkov <bp@alien8.de>, Marc Zyngier <maz@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Jonathan Cameron <jic23@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>, David Hildenbrand <david@kernel.org>,
	Security Officers <security@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <407ae03d-a0eb-427c-97d4-35889c3b79fe@sirena.org.uk>
References: <20261126171926.2766137-1-sashal@kernel.org>
 <20261126171926.2766137-2-sashal@kernel.org>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="lPa/q5snEEi8AxtO"
Content-Disposition: inline
In-Reply-To: <20261126171926.2766137-2-sashal@kernel.org>
X-Cookie: The Moral Majority is neither.


--lPa/q5snEEi8AxtO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Nov 26, 2026 at 12:19:24PM -0500, Sasha Levin wrote:
> Commit messages written by AI coding assistants are too long.
> Maintainers keep asking for them to be cut down [1][2][3][4]: they read
> like a copy of the assistant's analysis and bury what a reader needs.

> +Cover letter
> +============
> +
> +Every patch or series prepared with an AI assistant **MUST** come with a cover
> +letter, the "[PATCH 0/N]" mail that the patches are sent as replies to. This
> +includes a single patch; tool use that
> +Documentation/process/generated-content.rst puts out of scope does not count.
> +The cover letter holds the evidence that reviewers need to check the work. It
> +is posted with the patches and stays in the list archive.

Just echoing something Lorenzo said, please don't add this - if it's
just a single patch anything that needs to be said should be either in
the actual commit log or for administrative stuff that shouldn't make it
in there after the ---.

> +The cover letter **MUST** contain the following items, in this order. Do not
> +drop an item: if there is nothing to say, write that. For a series, say which
> +patch each item is about.
> +
> +1. The commit ID the work was done on, the architecture and configuration, and
> +   everything that was added to that tree to trigger or observe the problem:
> +   other patches, out-of-tree modules, fault injection, debugging code.

This can go at the bottom of the mail like b4 does.

> +2. How the problem was found: a report (give the link), a test, a tool, or
> +   reading the code. Name the tools that were used, as
> +   Documentation/process/generated-content.rst asks.
> +3. Whether the problem was seen to happen: on the unmodified tree, only with
> +   the additions from item 1, or never (found by analysis only).
> +4. The reproducer, or the exact steps that trigger the problem. See below for a
> +   bug that is or may be a vulnerability.
> +5. How the change was tested: the commands, and the results without and with
> +   the change. Leave out the output of successful builds.
> +6. The complete output that shows the problem. For a runtime failure this is
> +   the kernel log from boot up to and including the failure; for a build
> +   failure, a failing test or a tool report it is all the output of that
> +   command.

I don't desparately want people sending me the full output of an
allmodconfig even if there is an error message somewhere in there, like
people have been saying this is going way too far to the other extreme
and will just annoy everyone.

--lPa/q5snEEi8AxtO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNj8wACgkQJNaLcl1U
h9BcpQf/c4PY+VzUA6v2c+DrDfm/VSkSCP6eLN+3rSROs97V6spZNsqiz8uMzdNY
aso88tOcfk5C1DSayJE6Ku2LH+SHV3OB+8npUILZvtrnNRzQO2Qtf0SG+vaVvsj+
RVTOaFnFGYTwFDjQrj0OxBgjtxbnfYPQxGbsHHZIdfSKmMNLGpj/DKxNjXi3sNC8
BZiBldSlXf5dTsSXlpLpmudydcEFEtThv/kbM9VgW+D4nPNnuPUcEr3NJ8AkEGg3
/lb8e1YW9Zhrb8ydLtMZHVf5Y4qXitdp7Gs8NGGONk0dIsEJizy8pPgheEHCqJNW
7k5E6FLW8q44y6BvLwWisjkC7aPDZA==
=EL4G
-----END PGP SIGNATURE-----

--lPa/q5snEEi8AxtO--
